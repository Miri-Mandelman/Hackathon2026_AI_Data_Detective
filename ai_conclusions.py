import requests
import json

def summarize_table(analysis):

    cols = []

    for col in analysis["columns"]:
        line = f"- {col['name']} | type={col['type']} | unique={col['is_unique']} | null%={col['null_percentage']}"
        
        if col.get("is_numeric"):
            stats = col.get("numeric_stats")
            if stats:
                line += f" | stats: min={stats.get('min')}, max={stats.get('max')}, avg={stats.get('avg')}"
        else:
            examples = col.get("distinct_values", [])

            # רק 2 דוגמאות
            if examples:
                line += f" | examples: {', '.join(map(str, examples[:2]))}"
        cols.append(line)

    return {
        "table_name": analysis["table_name"],
        "row_count": analysis["row_count"],
        "columns": cols
    }

def table_conclusions_prompt( analysis):
    summary = summarize_table(analysis)
    prompt = f"""
You are a database analyst.

Your task is to infer the likely business meaning of a database table based only on structural and profiling metadata.

Instructions:
1. Analyze the table metadata carefully.
2. Infer the likely purpose of the table.
3. Identify important columns such as identifiers, descriptive attributes, and operational fields.
4. Do not invent facts that are not grounded in the metadata.
5. Return exactly one valid JSON object.
6. Do not include markdown.
7. Do not include explanations before or after the JSON.
8. The response must start with {{ and end with }}.

Return JSON in the following format:
{{
  "table_purpose": "",
  "primary_key_candidates": [],
  "confidence": "High/Medium/Low"
}}

Table metadata:
{json.dumps(summary, indent=2)}

"""
    return prompt

def summarize_all_tables_for_relashionship(analysis_results):
    result = ""
    for table_name, analysis in analysis_results.items():
        temp = f"Table: {table_name}\n Purpose: {analysis['table_purpose']}\n Primary Key candidates:"
        for pk in analysis['primary_key']:
            temp += f" {pk},"
        temp += "\nColumns:"
        for col in analysis['columns']:
            temp += f"Name: {col['name']} |"
            temp += f"Type: {col['type']}"
            
            examples = col.get("distinct_values", [])

            # רק 2 דוגמאות
            if examples:
                temp += f" | examples: {', '.join(map(str, examples[:2]))}"
            
        result += temp + "\n\n"
    return result

def relashionship_conclusions_prompt(analysis_results):
    summary = summarize_all_tables_for_relashionship(analysis_results)
    prompt = f"""
You are a data architect.

Your task is to infer possible relationships between database tables based on:
- table descriptions
- column names
- possible primary keys

For each possible relationship:
1. Identify the source table
2. Identify the target table
3. Suggest the columns that may form the relationship

Rules:
- Only suggest relationships that are logically plausible.
- Prefer columns that look like identifiers or references.
- If multiple candidate columns exist, list them.

Return JSON only in this format:

{{
  "relationships": [
    {{
      "from_table": "",
      "to_table": "",
      "from_column": "",
      "to_column": "",
      "confidence": "High | Medium | Low"
    }}
  ]
}}

Tables metadata:
{summary}

"""
    return prompt
        

def ask_mistral(prompt: str, num: int) -> dict:
    response = requests.post(
        "http://localhost:11434/api/generate",
        json={
            "model": "llama3.2:3b",
            "prompt": prompt,
            "format": "json",
            "stream": False,
            "keep_alive": "10m",
            "options": {
                "num_predict": num,
                "temperature": 0.1,
            }
        }
    )

    response.raise_for_status()
    text = response.json()["response"]

    try:
        return json.loads(text)
    except json.JSONDecodeError:
        return {
            "raw_response": text,
            "error": "Model did not return valid JSON"
        }
