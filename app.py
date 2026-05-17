"""
Streamlit Application for SQL Server Database Analysis
=======================================================
This application allows users to connect to a SQL Server database,
select tables, and analyze their structure and content.
"""

import streamlit as st
from sqlalchemy import create_engine, text, inspect
from sqlalchemy.engine import URL
import ai_conclusions
import time

# Page configuration
st.set_page_config(
    page_title="Data Detective",
    page_icon="🔍",
    layout="wide",
    initial_sidebar_state="expanded"
)

# Custom CSS for better styling
st.markdown("""
<style>
    .main-header {
        font-size: 2.5rem;
        font-weight: bold;
        color: #1e3a5f;
        text-align: center;
        margin-bottom: 2rem;
        padding: 1rem;
        background: linear-gradient(90deg, #1e3a5f, #2d5a87);
        color: white;
        border-radius: 10px;
    }
    .section-header {
        font-size: 1.5rem;
        font-weight: bold;
        color: #2d5a87;
        margin-top: 1.5rem;
        margin-bottom: 1rem;
        padding-bottom: 0.5rem;
        border-bottom: 2px solid #2d5a87;
    }
    .connection-form {
        background-color: #f8f9fa;
        padding: 1.5rem;
        border-radius: 10px;
        border: 1px solid #dee2e6;
    }
    .metric-card {
        background-color: #ffffff;
        padding: 1rem;
        border-radius: 8px;
        border-left: 4px solid #2d5a87;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        margin-bottom: 0.5rem;
    }
    .column-card {
        background-color: #ffffff;
        padding: 1rem;
        border-radius: 8px;
        border: 1px solid #dee2e6;
        margin-bottom: 1rem;
        box-shadow: 0 2px 4px rgba(0,0,0,0.05);
    }
    .unique-badge {
        background-color: #28a745;
        color: white;
        padding: 0.25rem 0.5rem;
        border-radius: 4px;
        font-size: 0.8rem;
    }
    .non-unique-badge {
        background-color: #dc3545;
        color: white;
        padding: 0.25rem 0.5rem;
        border-radius: 4px;
        font-size: 0.8rem;
    }
    .pk-badge{
        background-color: #28a745;
        color: white;
        padding: 0.25rem 0.5rem;
        border-radius: 4px;
        font-size: 0.8rem;
    }
    .numeric-badge {
        background-color: #17a2b8;
        color: white;
        padding: 0.25rem 0.5rem;
        border-radius: 4px;
        font-size: 0.8rem;
    }
    .stSelectbox, .stTextInput, .stNumberInput {
        margin-bottom: 1rem;
    }
    .info-box {
        background-color: #e7f3ff;
        border-left: 4px solid #2196F3;
        padding: 1rem;
        border-radius: 4px;
        margin: 1rem 0;
    }
    .error-box {
        background-color: #ffebee;
        border-left: 4px solid #f44336;
        padding: 1rem;
        border-radius: 4px;
        margin: 1rem 0;
    }
    .success-box {
        background-color: #e8f5e9;
        border-left: 4px solid #4caf50;
        padding: 1rem;
        border-radius: 4px;
        margin: 1rem 0;
    }
</style>
""", unsafe_allow_html=True)


def create_db_engine(connection_params: dict):
    """Create SQLAlchemy engine from connection parameters."""
    try:
        # For SQL Server, we use pyodbc driver
        connection_url = URL.create(
            "mssql+pyodbc",
            host=connection_params["server"],
            database=connection_params.get("database", ""),
            query={
                "driver": "ODBC Driver 17 for SQL Server",
                "trusted_connection": "yes" if connection_params.get("trusted_connection", True) else "no",
                "username": connection_params.get("username", ""),
                "password": connection_params.get("password", ""),
            } if not connection_params.get("trusted_connection", True) else {
                "driver": "ODBC Driver 17 for SQL Server",
                "trusted_connection": "yes"
            }
        )
        engine = create_engine(connection_url)
        return engine
    except Exception as e:
        st.error(f"Error creating database engine: {str(e)}")
        return None


def get_tables(engine) -> list:
    """Get list of tables from the database."""
    try:
        inspector = inspect(engine)
        tables = inspector.get_table_names()
        return tables
    except Exception as e:
        st.error(f"Error fetching tables: {str(e)}")
        return []


def get_table_row_count(engine, table_name: str) -> int:
    """Get the number of rows in a table."""
    try:
        with engine.connect() as conn:
            result = conn.execute(text(f"SELECT COUNT(*) FROM {table_name}"))
            return result.scalar()
    except Exception as e:
        st.error(f"Error getting row count: {str(e)}")
        return 0


def get_column_info(engine, table_name: str) -> list:
    """Get column information from the table."""
    try:
        inspector = inspect(engine)
        columns = inspector.get_columns(table_name)
        return columns
    except Exception as e:
        st.error(f"Error getting column info: {str(e)}")
        return []


def check_column_unique(engine, table_name: str, column_name: str) -> bool:
    """Check if column values are unique."""
    try:
        with engine.connect() as conn:
            # Compare count of distinct values with total count
            query = text(f"""
                SELECT CASE 
                    WHEN (SELECT COUNT(DISTINCT [{column_name}]) FROM [{table_name}]) 
                         = (SELECT COUNT(*) FROM [{table_name}] WHERE [{column_name}] IS NOT NULL)
                    THEN 1 ELSE 0 END AS is_unique
            """)
            result = conn.execute(query)
            return result.scalar() == 1
    except Exception as e:
        return False


def get_null_percentage(engine, table_name: str, column_name: str) -> float:
    """Get percentage of null values in a column."""
    try:
        with engine.connect() as conn:
            query = text(f"""
                SELECT 
                    CAST(SUM(CASE WHEN [{column_name}] IS NULL THEN 1 ELSE 0 END) AS FLOAT) / 
                    CAST(CASE WHEN COUNT(*) = 0 THEN 1 ELSE COUNT(*) END AS FLOAT) * 100 
                    AS null_percentage
                FROM [{table_name}]
            """)
            result = conn.execute(query)
            return result.scalar() or 0.0
    except Exception as e:
        return 0.0


def get_numeric_stats(engine, table_name: str, column_name: str) -> dict:
    """Get min, max, and average values for numeric columns."""
    try:
        with engine.connect() as conn:
            query = text(f"""
                SELECT 
                    MIN([{column_name}]) AS min_val,
                    MAX([{column_name}]) AS max_val,
                    AVG([{column_name}]) AS avg_val
                FROM [{table_name}]
                WHERE [{column_name}] IS NOT NULL
            """)
            result = conn.execute(query)
            row = result.fetchone()
            return {
                "min": row.min_val if row.min_val is not None else None,
                "max": row.max_val if row.max_val is not None else None,
                "avg": row.avg_val if row.avg_val is not None else None
            }
    except Exception as e:
        return {"min": None, "max": None, "avg": None}


def get_distinct_values(engine, table_name: str, column_name: str, limit: int = 5) -> list:
    """Get distinct values from a column."""
    try:
        with engine.connect() as conn:
            query = text(f"""
                SELECT DISTINCT [{column_name}]
                FROM [{table_name}]
                WHERE [{column_name}] IS NOT NULL
                ORDER BY [{column_name}]
                OFFSET 0 ROWS FETCH NEXT {limit} ROWS ONLY
            """)
            result = conn.execute(query)
            return [str(row[0]) for row in result.fetchall()]
    except Exception as e:
        return []


def is_numeric_type(sql_type: str) -> bool:
    """Check if SQL type is numeric."""
    numeric_types = [
        'int', 'bigint', 'smallint', 'tinyint', 'bit',
        'decimal', 'numeric', 'float', 'real', 'money', 'smallmoney'
    ]
    sql_type_lower = sql_type.lower()
    return any(ntype in sql_type_lower for ntype in numeric_types)


def ai_analyze_table(analysis: dict) -> dict:
    """Use AI to analyze the table based on its metadata."""
    st.markdown(f"""**AI Analysis in Progress...**   
                    table: {analysis["table_name"]}""")
    start = time.time()
    prompt = ai_conclusions.table_conclusions_prompt(analysis)
    #st.markdown(f"Prompt length: {len(prompt)} characters for {analysis['table_name']}")
    result = ai_conclusions.ask_mistral(prompt, 300)
    end = time.time()
    st.markdown(f"AI Analysis completed for {analysis['table_name']} time = {end-start:.2f} seconds")
    return result

def analyze_table(engine, table_name: str) -> dict:
    """Perform complete analysis of a table."""
    analysis = {
        "table_name": table_name,
        "row_count": get_table_row_count(engine, table_name),
        "columns": []
    }
    
    # Get column information
    columns = get_column_info(engine, table_name)
    analysis["column_count"] = len(columns)
    
    for col in columns:
        col_name = col["name"]
        col_type = str(col["type"])
        
        column_analysis = {
            "name": col_name,
            "type": col_type,
            "is_unique": check_column_unique(engine, table_name, col_name),
            "null_percentage": get_null_percentage(engine, table_name, col_name),
            "is_numeric": is_numeric_type(col_type),
            "distinct_values": get_distinct_values(engine, table_name, col_name)
        }
        
        # Get numeric stats if applicable
        if column_analysis["is_numeric"]:
            column_analysis["numeric_stats"] = get_numeric_stats(engine, table_name, col_name)
        
        analysis["columns"].append(column_analysis)

    ai_results = ai_analyze_table(analysis)
    analysis["ai_analysis"] = ai_results
    analysis["table_purpose"] = ai_results["table_purpose"]
    analysis["primary_key"] = ai_results["primary_key_candidates"]
    
    return analysis

def analyze_relashionships(analysis_results: dict) -> dict:
    """Use AI to analyze potential relationships between tables based on their metadata."""
    st.markdown("**AI Relashionshsip Analysis in Progress...**")
    start = time.time()
    prompt = ai_conclusions.relashionship_conclusions_prompt(analysis_results)
    #st.markdown(f"Prompt length: {len(prompt)} characters")
    #st.markdown(f"{prompt}")
    result = ai_conclusions.ask_mistral(prompt,800)
    end = time.time()
    st.markdown(f"AI Analysis completed for relationships time = {end-start:.2f} seconds")
    return result

def main():
    """Main application function."""
    
    # Header
    st.markdown('<div class="main-header">🔍 Database Tables and Relationship Analyzer</div>', unsafe_allow_html=True)
    st.markdown("Connect to your SQL Server database, select tables, and analyze their structure and content.")
    st.markdown("---")
    
    # Initialize session state
    if 'engine' not in st.session_state:
        st.session_state.engine = None
    if 'tables' not in st.session_state:
        st.session_state.tables = []
    if 'analysis_results' not in st.session_state:
        st.session_state.analysis_results = {}
    
    # Sidebar - Connection Details
    with st.sidebar:
        st.header("🔌 Connection Details")
        st.markdown("Enter your SQL Server connection details:")
        
        # Connection form
        with st.container():
            st.markdown('<div class="connection-form">', unsafe_allow_html=True)
            
            # Server
            server = st.text_input(
                "Server",
                placeholder="localhost\\SQLEXPRESS or 192.168.1.1",
                help="Enter the SQL Server instance name or IP address"
            )
            
            # Database
            database = st.text_input(
                "Database",
                placeholder="YourDatabaseName",
                help="Enter the database name"
            )
            
            # Authentication type
            auth_type = st.radio(
                "Authentication",
                ["Windows Authentication", "SQL Server Authentication"],
                horizontal=True
            )
            
            username = ""
            password = ""
            
            if auth_type == "SQL Server Authentication":
                username = st.text_input("Username", placeholder="sa")
                password = st.text_input("Password", type="password", placeholder="Enter password")
            
            connect_button = st.button("🔗 Connect to Database", type="primary", use_container_width=True)
            
            st.markdown('</div>', unsafe_allow_html=True)
        
        # Connection status
        if st.session_state.engine is not None:
            st.markdown('<div class="success-box">✅ Connected successfully!</div>', unsafe_allow_html=True)
    
    # Main content
    if connect_button:
        if not server:
            st.markdown('<div class="error-box">⚠️ Please enter a server name</div>', unsafe_allow_html=True)
        elif not database:
            st.markdown('<div class="error-box">⚠️ Please enter a database name</div>', unsafe_allow_html=True)
        else:
            with st.spinner("Connecting to database..."):
                connection_params = {
                    "server": server,
                    "database": database,
                    "trusted_connection": auth_type == "Windows Authentication",
                    "username": username,
                    "password": password
                }
                
                engine = create_db_engine(connection_params)
                
                if engine:
                    try:
                        # Test connection
                        with engine.connect() as conn:
                            conn.execute(text("SELECT 1"))
                        
                        st.session_state.engine = engine
                        st.session_state.tables = get_tables(engine)
                        st.session_state.analysis_results = {}
                        st.rerun()
                    except Exception as e:
                        st.markdown(f'<div class="error-box">⚠️ Connection failed: {str(e)}</div>', unsafe_allow_html=True)
    
    # Table selection and analysis
    if st.session_state.engine is not None and st.session_state.tables:
        st.markdown("---")
        st.markdown('<div class="section-header">📋 Select Tables to Analyze</div>', unsafe_allow_html=True)
        
        # Table selection
        col1, col2 = st.columns([2, 1])
        with col1:
            selected_tables = st.multiselect(
                "Choose tables from the database:",
                options=st.session_state.tables,
                default=[],
                help="Select one or more tables to analyze"
            )
        
        with col2:
            st.write("")  # Spacing
            st.write("")  # Spacing
            if st.button("📊 Analyze Selected Tables", type="primary", use_container_width=True):
                if selected_tables:
                    with st.spinner("Analyzing tables... This may take a moment."):
                        for table in selected_tables:
                            st.session_state.analysis_results[table] = analyze_table(
                                st.session_state.engine, table
                            )
                    st.rerun()
                else:
                    st.warning("Please select at least one table")
        
        # Display analysis results
        if st.session_state.analysis_results:
            st.markdown("---")

            for table_name, analysis in st.session_state.analysis_results.items():
                with st.expander(f"📊 {table_name} - {analysis['row_count']:,} rows, {analysis['column_count']} columns", expanded=False):
                   
                    # Table summary
                    col1, col2, col3= st.columns(3)
                    with col1:
                        st.metric("Table Name", table_name)
                    with col2:
                        st.metric("Total Rows", f"{analysis['row_count']:,}")
                    with col3:
                        st.metric("Total Columns", analysis['column_count'])
                    
                    st.markdown(f"#### Table Description - by AI analysis")
                    st.markdown(f"{analysis['table_purpose']}")
                    #st.markdown(f"{analysis['ai_analysis']}")
                    
                    
                    st.markdown("---")

                    st.markdown("### Column Details")
                    
                    # Display each column
                    for idx, col in enumerate(analysis['columns'], 1):
                        with st.container():
                            p1,p2 = st.columns(2)
                            with p1:
                                st.markdown(f"**Column {idx}: {col['name']}**")
                            with p2:
                                #is PK
                                if col['name'] in analysis['primary_key']:
                                    st.markdown('<span class="pk-badge">Optional Primary Key (by AI)</span>', unsafe_allow_html=True)

                            # Column info in a row
                            c1, c2, c3, c4 = st.columns(4)
                            with c1:
                                st.markdown(f"**Type:** `{col['type']}`")
                            with c2:
                                if col['is_unique']:
                                    st.markdown('<span class="unique-badge">✓ Unique</span>', unsafe_allow_html=True)
                                else:
                                    st.markdown('<span class="non-unique-badge">✗ Not Unique</span>', unsafe_allow_html=True)
                            with c3:
                                st.metric("Null %", f"{col['null_percentage']:.2f}%")
                            with c4:
                                if col['is_numeric']:
                                    st.markdown('<span class="numeric-badge">Numeric</span>', unsafe_allow_html=True)
                            
                            # Numeric stats
                            if col['is_numeric'] and col.get('numeric_stats'):
                                stats = col['numeric_stats']
                                ns1, ns2, ns3 = st.columns(3)
                                with ns1:
                                    st.metric("Min Value", f"{stats['min']:.2f}" if stats['min'] is not None else "N/A")
                                with ns2:
                                    st.metric("Max Value", f"{stats['max']:.2f}" if stats['max'] is not None else "N/A")
                                with ns3:
                                    st.metric("Average Value", f"{stats['avg']:.2f}" if stats['avg'] is not None else "N/A")
                            
                            # Distinct values
                            if col['distinct_values']:
                                st.markdown(f"**5 Distinct Values:** {', '.join(col['distinct_values'])}")
                            else:
                                st.markdown("**5 Distinct Values:** None (all null or no data)")
                            
                            st.markdown("---")

            #relationships
            relashionships = analyze_relashionships(st.session_state.analysis_results)   
            st.markdown("### Relationships")
            st.json(relashionships)
       
    
    # Show available tables if connected
    elif st.session_state.engine is not None:
        st.info("No tables found in the database or tables not loaded yet.")
    
    # Instructions when not connected
    else:
        st.markdown("### How to Use")
        st.markdown("""
        1. **Enter Connection Details** - Use the sidebar to enter your SQL Server connection details
        2. **Connect** - Click the "Connect to Database" button
        3. **Select Tables** - Choose tables from the dropdown
        4. **Analyze** - Click "Analyze Selected Tables" to get detailed information
        
        The analysis includes:
        - Table and row counts
        - Column names and types
        - Uniqueness check for each column
        - Null percentage
        - For numeric columns: Min, Max, and Average values
        - Five distinct values for each column
        """)
        
        st.markdown("### Supported SQL Server Types")
        st.markdown("""
        - **Numeric:** int, bigint, smallint, tinyint, bit, decimal, numeric, float, real, money, smallmoney
        - **String:** varchar, nvarchar, char, nchar, text, ntext
        - **Date/Time:** datetime, datetime2, date, time, timestamp
        - **Other:** binary, varbinary, uniqueidentifier, etc.
        """)


if __name__ == "__main__":
    main()
