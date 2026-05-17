-- ============================================================================
-- UNIVERSITY EDUCATION SYSTEM - MESSY DATASET FOR DATA DETECTIVE TESTING
-- ============================================================================
-- This dataset contains intentionally flawed data to test a Data Detective System
-- Features: Mismatched column names, duplicates, NULLs, denormalized data
-- ============================================================================

-- ============================================================================
-- TABLE 1: STUDENTS (Primary student table)
-- Issues: Duplicate entries, inconsistent naming, unnecessary columns
-- ============================================================================
DROP TABLE IF EXISTS STUDENTS;
CREATE TABLE STUDENTS (
    STUDENT_ID VARCHAR(10),
    FIRST_NAME VARCHAR(50),
    LAST_NAME VARCHAR(50),
    EMAIL VARCHAR(100),
    PHONE VARCHAR(20),
    DATE_OF_BIRTH DATE,
    ADDRESS VARCHAR(200),
    CITY VARCHAR(50),
    STATE VARCHAR(50),
    ZIP_CODE VARCHAR(20),
    MAJOR VARCHAR(100),
    MINOR VARCHAR(100),                    -- Unnecessary column (rarely used)
    START_DATE DATE,
    EXPECTED_GRADUATION DATE,
    STATUS VARCHAR(20),                    -- ACTIVE, INACTIVE, GRADUATED, SUSPENDED
    GPA DECIMAL(3,2),
    CREDITS_EARNED INT,
    REGISTRATION_DATE DATE,                -- Redundant (duplicate of START_DATE)
    LAST_LOGIN DATE,                       -- Unnecessary for academic analysis
    EMERGENCY_CONTACT VARCHAR(100),        -- Unnecessary column
    EMERGENCY_PHONE VARCHAR(20),            -- Unnecessary column
    NOTES TEXT                              -- Unnecessary column
);

-- Insert messy student data with duplicates and NULLs
INSERT INTO STUDENTS (STUDENT_ID, FIRST_NAME, LAST_NAME, EMAIL, PHONE, DATE_OF_BIRTH, ADDRESS, CITY, STATE, ZIP_CODE, MAJOR, MINOR, START_DATE, EXPECTED_GRADUATION, STATUS, GPA, CREDITS_EARNED, REGISTRATION_DATE, LAST_LOGIN, EMERGENCY_CONTACT, EMERGENCY_PHONE, NOTES) VALUES
('STU001', 'John', 'Smith', 'john.smith@university.edu', '555-0101', '2002-03-15', '123 Oak Street', 'Boston', 'MA', '02115', 'Computer Science', NULL, '2020-09-01', '2024-05-15', 'ACTIVE', 3.75, 85, '2020-08-15', '2024-01-10', 'Mary Smith', '555-0102', NULL),
('STU002', 'Sarah', 'Johnson', 'sarah.j@university.edu', '555-0202', '2001-07-22', '456 Maple Ave', 'Cambridge', 'MA', '02139', 'Mathematics', 'Physics', '2019-09-01', '2023-05-15', 'ACTIVE', 3.92, 110, '2019-08-20', '2024-01-12', 'Robert Johnson', '555-0203', 'Excellent student'),
('STU003', 'Michael', 'Brown', 'mbrown@university.edu', '555-0303', '2002-11-08', '789 Pine Road', 'Brookline', 'MA', '02445', 'Biology', NULL, '2020-09-01', '2024-05-15', 'ACTIVE', 3.45, 78, '2020-08-18', '2024-01-08', NULL, NULL, NULL),
('STU004', 'Emily', 'Davis', 'emily.davis@university.edu', '555-0404', '2001-05-30', '321 Elm Street', 'Newton', 'MA', '02458', 'Chemistry', 'Biology', '2019-09-01', '2023-05-15', 'ACTIVE', 3.68, 105, '2019-08-22', '2024-01-11', 'Thomas Davis', '555-0405', NULL),
('STU005', 'David', 'Wilson', 'dwilson@university.edu', NULL, '2000-09-12', '555 Birch Lane', 'Somerville', 'MA', '02143', 'Physics', NULL, '2018-09-01', '2022-05-15', 'GRADUATED', 3.55, 130, '2018-08-25', NULL, 'Susan Wilson', '555-0505', NULL),
('STU006', 'Jessica', 'Martinez', 'jess.m@university.edu', '555-0606', '2002-01-25', '678 Cedar Court', 'Medford', 'MA', '02155', 'Computer Science', 'Mathematics', '2020-09-01', '2024-05-15', 'ACTIVE', 3.88, 92, '2020-08-17', '2024-01-09', NULL, NULL, ' Scholarship recipient'),
('STU007', 'Christopher', 'Anderson', 'canderson@university.edu', '555-0707', '2001-12-03', '890 Spruce Street', 'Quincy', 'MA', '02169', 'Engineering', NULL, '2019-09-01', '2023-05-15', 'SUSPENDED', 2.15, 65, '2019-08-19', '2023-11-15', 'Lisa Anderson', '555-0708', 'Academic probation'),
('STU003', 'Michael', 'Brown', 'mbrown@university.edu', '555-0303', '2002-11-08', '789 Pine Road', 'Brookline', 'MA', '02445', 'Biology', NULL, '2020-09-01', '2024-05-15', 'ACTIVE', 3.45, 78, '2020-08-18', '2024-01-08', NULL, NULL, NULL),  -- DUPLICATE
('STU008', 'Amanda', 'Taylor', 'ataylor@university.edu', '555-0808', '2002-06-18', '234 Willow Way', 'Waltham', 'MA', '02451', 'Mathematics', NULL, '2020-09-01', '2024-05-15', 'ACTIVE', 3.22, 72, '2020-08-20', '2024-01-07', 'James Taylor', '555-0809', NULL),
('STU009', 'Daniel', 'Thomas', 'dthomas@university.edu', '555-0909', '2001-08-07', '567 Aspen Drive', 'Arlington', 'MA', '02474', 'Biology', 'Chemistry', '2019-09-01', '2023-05-15', 'ACTIVE', 3.71, 108, '2019-08-21', '2024-01-10', NULL, NULL, NULL),
('STU010', 'Jennifer', 'Jackson', 'jjackson@university.edu', NULL, '2000-04-14', '901 Poplar Place', 'Watertown', 'MA', '02472', 'English', NULL, '2018-09-01', '2022-05-15', 'GRADUATED', 3.88, 128, '2018-08-24', NULL, 'Mark Jackson', '555-1010', 'Dean''s List'),
('STU011', 'Matthew', 'White', 'mwhite@university.edu', '555-1111', '2002-02-28', '135 Hickory Road', 'Belmont', 'MA', '02478', 'Computer Science', NULL, '2021-09-01', '2025-05-15', 'ACTIVE', 3.15, 45, '2021-08-16', '2024-01-11', NULL, NULL, NULL),
('STU012', 'Ashley', 'Harris', 'aharris@university.edu', '555-1212', '2001-10-19', '246 Chestnut Ave', 'Lexington', 'MA', '02420', 'Engineering', 'Physics', '2019-09-01', '2023-05-15', 'ACTIVE', 3.59, 99, '2019-08-18', '2024-01-08', NULL, NULL, NULL),
('STU013', 'Joshua', 'Martin', 'jmartin@university.edu', '555-1313', NULL, '357 Walnut Street', 'Burlington', 'MA', '01803', 'Chemistry', NULL, '2020-09-01', '2024-05-15', 'INACTIVE', NULL, 55, '2020-08-19', NULL, 'Karen Martin', '555-1314', 'On leave'),
('STU014', 'Stephanie', 'Garcia', 'sgarcia@university.edu', '555-1414', '2002-07-09', '468 Beech Lane', 'Woburn', 'MA', '01801', 'Mathematics', 'Computer Science', '2020-09-01', '2024-05-15', 'ACTIVE', 3.82, 88, '2020-08-17', '2024-01-12', NULL, NULL, NULL),
('STU015', 'Andrew', 'Lee', 'alee@university.edu', '555-1515', '2001-03-22', '579 Ash Street', 'Reading', 'MA', '01867', 'Physics', NULL, '2019-09-01', '2023-05-15', 'ACTIVE', 3.44, 102, '2019-08-20', '2024-01-09', NULL, NULL, NULL);


-- ============================================================================
-- TABLE 2: DEPARTMENTS
-- Issues: Different ID naming (DEPT_ID vs DEPARTMENT_CODE), unnecessary columns
-- ============================================================================
DROP TABLE IF EXISTS DEPARTMENTS;
CREATE TABLE DEPARTMENTS (
    DEPT_ID VARCHAR(10),
    DEPARTMENT_NAME VARCHAR(100),
    DEPARTMENT_CODE VARCHAR(10),           -- Redundant (should match DEPT_ID)
    DEPARTMENT_HEAD VARCHAR(100),
    DEPARTMENT_CHAIR VARCHAR(100),         -- Redundant (duplicate of DEPARTMENT_HEAD)
    BUILDING_CODE VARCHAR(10),
    PHONE VARCHAR(20),
    EMAIL VARCHAR(100),
    WEBSITE VARCHAR(200),                  -- Unnecessary for analysis
    BUDGET DECIMAL(15,2),
    ESTABLISHED_YEAR INT,                  -- Unnecessary column
    ACCREDITATION_DATE DATE,               -- Unnecessary column
    ROOM_COUNT INT                         -- Unnecessary column
);

INSERT INTO DEPARTMENTS (DEPT_ID, DEPARTMENT_NAME, DEPARTMENT_CODE, DEPARTMENT_HEAD, DEPARTMENT_CHAIR, BUILDING_CODE, PHONE, EMAIL, WEBSITE, BUDGET, ESTABLISHED_YEAR, ACCREDITATION_DATE, ROOM_COUNT) VALUES
('CS', 'Computer Science', 'CS', 'Dr. Robert Chen', 'Dr. Robert Chen', 'SCI', '617-555-1001', 'cs@university.edu', 'https://cs.university.edu', 2500000, 1985, '2020-05-15', 25),
('MATH', 'Mathematics', 'MATH', 'Dr. Susan Williams', 'Dr. Susan Williams', 'LIB', '617-555-1002', 'math@university.edu', 'https://math.university.edu', 1800000, 1960, '2019-04-20', 18),
('BIO', 'Biology', 'BIO', 'Dr. James Miller', 'Dr. James Miller', 'SCI', '617-555-1003', 'bio@university.edu', 'https://bio.university.edu', 2200000, 1970, '2021-03-10', 22),
('CHEM', 'Chemistry', 'CHEM', 'Dr. Patricia Davis', 'Dr. Patricia Davis', 'SCI', '617-555-1004', 'chem@university.edu', 'https://chem.university.edu', 1900000, 1975, '2020-06-22', 20),
('PHYS', 'Physics', 'PHYS', 'Dr. Michael Brown', 'Dr. Michael Brown', 'SCI', '617-555-1005', 'physics@university.edu', 'https://physics.university.edu', 2100000, 1965, '2018-09-14', 19),
('ENG', 'Engineering', 'ENG', 'Dr. Lisa Wilson', 'Dr. Lisa Wilson', 'ENG', '617-555-1006', 'engineering@university.edu', 'https://eng.university.edu', 3500000, 1990, '2022-01-30', 35),
('ENG', 'English', 'ENG', 'Dr. Margaret Taylor', 'Dr. Margaret Taylor', 'ART', '617-555-1007', 'english@university.edu', 'https://english.university.edu', 1200000, 1955, '2019-11-08', 15);  -- NAME CONFLICT: Same code as Engineering 


-- ============================================================================
-- TABLE 3: COURSES
-- Issues: COURSE_CODE vs COURSE_NUMBER, unnecessary columns, NULLs
-- ============================================================================
DROP TABLE IF EXISTS COURSES;
CREATE TABLE COURSES (
    COURSE_CODE VARCHAR(15),
    COURSE_NUMBER VARCHAR(15),             -- Redundant with COURSE_CODE
    COURSE_NAME VARCHAR(100),
    DESCRIPTION TEXT,
    CREDITS INT,
    DEPARTMENT_ID VARCHAR(10),
    LEVEL VARCHAR(20),                     -- Undergraduate, Graduate
    MAX_CAPACITY INT,
    CURRENT_ENROLLMENT INT,                -- Denormalized (should be calculated)
    INSTRUCTOR_ID VARCHAR(10),             -- Should reference FACULTY but not labeled as FK
    TEXTBOOK_ISBN VARCHAR(30),              -- Unnecessary column
    PREREQUISITES VARCHAR(100),            -- Unnecessary column
    SEMESTER_OFFERED VARCHAR(50),           -- Unnecessary column
    SYLLABUS_LINK VARCHAR(200)             -- Unnecessary column
);

INSERT INTO COURSES (COURSE_CODE, COURSE_NUMBER, COURSE_NAME, DESCRIPTION, CREDITS, DEPARTMENT_ID, LEVEL, MAX_CAPACITY, CURRENT_ENROLLMENT, INSTRUCTOR_ID, TEXTBOOK_ISBN, PREREQUISITES, SEMESTER_OFFERED, SYLLABUS_LINK) VALUES
('CS101', 'CS101', 'Introduction to Programming', 'Basic programming concepts using Python', 4, 'CS', 'Undergraduate', 35, 32, 'FAC001', '978-0131103627', NULL, 'Fall/Spring', 'https://cs.university.edu/syllabi/cs101.pdf'),
('CS201', 'CS201', 'Data Structures', 'Arrays, linked lists, trees, graphs', 4, 'CS', 'Undergraduate', 30, 28, 'FAC002', '978-0262033848', 'CS101', 'Fall/Spring', 'https://cs.university.edu/syllabi/cs201.pdf'),
('CS301', 'CS301', 'Database Systems', 'Relational databases, SQL, normalization', 3, 'CS', 'Undergraduate', 25, 22, 'FAC003', '978-0078022159', 'CS201', 'Spring', 'https://cs.university.edu/syllabi/cs301.pdf'),
('MATH101', 'MATH101', 'Calculus I', 'Limits, derivatives, integrals', 4, 'MATH', 'Undergraduate', 40, 38, 'FAC004', '978-0321976394', NULL, 'Fall/Spring', 'https://math.university.edu/syllabi/math101.pdf'),
('MATH201', 'MATH201', 'Linear Algebra', 'Matrices, vector spaces, linear transformations', 3, 'MATH', 'Undergraduate', 30, 25, 'FAC005', '978-0321982384', 'MATH101', 'Fall/Spring', NULL),
('MATH301', 'MATH301', 'Differential Equations', 'First and second order ODEs', 3, 'MATH', 'Undergraduate', 25, NULL, 'FAC005', '978-0321970058', 'MATH201', 'Spring', 'https://math.university.edu/syllabi/math301.pdf'),
('BIO101', 'BIO101', 'General Biology I', 'Cell biology, genetics, evolution', 4, 'BIO', 'Undergraduate', 35, 35, 'FAC006', '978-0134093413', NULL, 'Fall/Spring', 'https://bio.university.edu/syllabi/bio101.pdf'),
('BIO201', 'BIO201', 'Genetics', 'Mendelian and molecular genetics', 4, 'BIO', 'Undergraduate', 30, 27, 'FAC007', '978-0073525321', 'BIO101', 'Spring', 'https://bio.university.edu/syllabi/bio201.pdf'),
('CHEM101', 'CHEM101', 'General Chemistry I', 'Atomic structure, bonding, stoichiometry', 4, 'CHEM', 'Undergraduate', 32, 30, 'FAC008', '978-0073402738', NULL, 'Fall/Spring', 'https://chem.university.edu/syllabi/chem101.pdf'),
('CHEM201', 'CHEM201', 'Organic Chemistry I', 'Carbon chemistry, reactions, mechanisms', 4, 'CHEM', 'Undergraduate', 28, 26, 'FAC009', '978-1305586022', 'CHEM101', 'Fall', 'https://chem.university.edu/syllabi/chem201.pdf'),
('PHYS101', 'PHYS101', 'Physics I', 'Mechanics, thermodynamics', 4, 'PHYS', 'Undergraduate', 35, 33, 'FAC010', '978-0321902785', 'MATH101', 'Fall/Spring', 'https://physics.university.edu/syllabi/phys101.pdf'),
('PHYS201', 'PHYS201', 'Physics II', 'Electricity, magnetism, optics', 4, 'PHYS', 'Undergraduate', 30, NULL, 'FAC010', '978-0321902815', 'PHYS101', 'Spring', 'https://physics.university.edu/syllabi/phys201.pdf'),
('ENG101', 'ENG101', 'English Composition', 'Academic writing, critical thinking', 3, 'ENG', 'Undergraduate', 25, 23, 'FAC011', '978-0312600700', NULL, 'Fall/Spring', 'https://english.university.edu/syllabi/eng101.pdf'),
('CS401', 'CS401', 'Machine Learning', 'Supervised and unsupervised learning', 3, 'CS', 'Graduate', 20, 15, 'FAC002', '978-0262033848', 'CS301', 'Fall', 'https://cs.university.edu/syllabi/cs401.pdf');


-- ============================================================================
-- TABLE 4: FACULTY
-- Issues: FACULTY_ID vs INSTRUCTOR_ID, inconsistent with other tables
-- ============================================================================
DROP TABLE IF EXISTS FACULTY;
CREATE TABLE FACULTY (
    FACULTY_ID VARCHAR(10) ,
    FULL_NAME VARCHAR(100),
    FIRST_NAME VARCHAR(50),
    LAST_NAME VARCHAR(50),
    EMAIL VARCHAR(100),
    PHONE VARCHAR(20),
    DEPARTMENT_CODE VARCHAR(10),
    DEPARTMENT_REF VARCHAR(10),             -- Redundant (should match DEPARTMENT_CODE)
    HIRE_DATE DATE,
    TITLE VARCHAR(50),
    OFFICE_LOCATION VARCHAR(50),
    OFFICE_BUILDING VARCHAR(50),            -- Redundant with OFFICE_LOCATION
    SALARY DECIMAL(12,2),
    TENURE_STATUS VARCHAR(20),
    SPECIALIZATION VARCHAR(200),           -- Unnecessary column
    PUBLICATION_COUNT INT,                 -- Unnecessary column
    OFFICE_HOURS VARCHAR(100)               -- Unnecessary column
);

INSERT INTO FACULTY (FACULTY_ID, FULL_NAME, FIRST_NAME, LAST_NAME, EMAIL, PHONE, DEPARTMENT_CODE, DEPARTMENT_REF, HIRE_DATE, TITLE, OFFICE_LOCATION, OFFICE_BUILDING, SALARY, TENURE_STATUS, SPECIALIZATION, PUBLICATION_COUNT, OFFICE_HOURS) VALUES
('FAC001', 'Dr. Alice Johnson', 'Alice', 'Johnson', 'ajohnson@university.edu', '617-555-2001', 'CS', 'CS', '2010-08-20', 'Professor', 'SCI-301', 'Science Building', 125000, 'Tenured', 'Programming Languages', 45, 'MW 2-4pm'),
('FAC002', 'Dr. Bob Williams', 'Bob', 'Williams', 'bwilliams@university.edu', '617-555-2002', 'CS', 'CS', '2008-01-15', 'Associate Professor', 'SCI-302', 'Science Building', 110000, 'Tenured', 'Algorithms', 62, 'TTh 10am-12pm'),
('FAC003', 'Dr. Carol Martinez', 'Carol', 'Martinez', 'cmartinez@university.edu', '617-555-2003', 'CS', 'CS', '2015-08-25', 'Assistant Professor', 'SCI-303', 'Science Building', 95000, 'Tenure-Track', 'Database Systems', 28, 'MWF 1-3pm'),
('FAC004', 'Dr. David Brown', 'David', 'Brown', 'dbrown@university.edu', '617-555-2004', 'MATH', 'MATH', '2005-01-10', 'Professor', 'LIB-401', 'Library', 130000, 'Tenured', 'Calculus', 55, 'TTh 2-4pm'),
('FAC005', 'Dr. Eva Garcia', 'Eva', 'Garcia', 'egarcia@university.edu', '617-555-2005', 'MATH', 'MATH', '2012-09-01', 'Associate Professor', 'LIB-402', 'Library', 105000, 'Tenured', 'Linear Algebra', 38, 'MW 10am-12pm'),
('FAC006', 'Dr. Frank Lee', 'Frank', 'Lee', 'flee@university.edu', '617-555-2006', 'BIO', 'BIO', '2007-08-15', 'Professor', 'SCI-401', 'Science Building', 120000, 'Tenured', 'Cell Biology', 70, 'MWF 3-5pm'),
('FAC007', 'Dr. Grace Kim', 'Grace', 'Kim', 'gkim@university.edu', '617-555-2007', 'BIO', 'BIO', '2018-01-20', 'Assistant Professor', 'SCI-402', 'Science Building', 85000, 'Tenure-Track', 'Genetics', 15, 'TTh 1-3pm'),
('FAC008', 'Dr. Henry Wilson', 'Henry', 'Wilson', 'hwilson@university.edu', '617-555-2008', 'CHEM', 'CHEM', '2003-08-30', 'Professor', 'SCI-501', 'Science Building', 135000, 'Tenured', 'Organic Chemistry', 85, 'MW 11am-1pm'),
('FAC009', 'Dr. Irene Davis', 'Irene', 'Davis', 'idavis@university.edu', '617-555-2009', 'CHEM', 'CHEM', '2016-01-15', 'Associate Professor', 'SCI-502', 'Science Building', 98000, 'Tenure-Track', 'Biochemistry', 25, 'TTh 3-5pm'),
('FAC010', 'Dr. Jack Taylor', 'Jack', 'Taylor', 'jtaylor@university.edu', '617-555-2010', 'PHYS', 'PHYS', '2009-08-20', 'Professor', 'SCI-601', 'Science Building', 122000, 'Tenured', 'Quantum Physics', 52, 'MWF 10am-12pm'),
('FAC011', 'Dr. Karen Anderson', 'Karen', 'Anderson', 'kanderson@university.edu', '617-555-2011', 'ENG', 'ENG', '2011-01-10', 'Associate Professor', 'ART-201', 'Arts Building', 95000, 'Tenured', 'Composition', 33, 'TTh 9-11am'),
('FAC012', 'Dr. Leo Thomas', 'Leo', 'Thomas', 'lthomas@university.edu', '617-555-2012', 'ENG', 'ENG', '2020-08-25', 'Assistant Professor', NULL, NULL, 75000, 'Tenure-Track', 'Literature', 8, NULL),  -- NULL office
('FAC013', 'Dr. Mark Robinson', 'Mark', 'Robinson', 'mrobinson@university.edu', NULL, 'CS', 'CS', '2021-08-30', 'Lecturer', 'SCI-304', 'Science Building', 65000, 'Adjunct', 'Web Development', 3, 'MW 4-6pm');  -- NULL phone


-- ============================================================================
-- TABLE 5: ENROLLMENTS
-- Issues: ENROLLMENT_KEY vs STUDENT_ID_REF, mismatched naming
-- ============================================================================
DROP TABLE IF EXISTS ENROLLMENTS;
CREATE TABLE ENROLLMENTS (
    ENROLLMENT_KEY VARCHAR(15),
    STUDENT_ID_REF VARCHAR(10),
    STUDENT_NUMBER VARCHAR(10),            -- Redundant (should match STUDENT_ID_REF)
    COURSE_CODE_REF VARCHAR(15),
    COURSE_NUMBER_FK VARCHAR(15),          -- Redundant with COURSE_CODE_REF
    ENROLLMENT_DATE DATE,
    STATUS VARCHAR(20),                    -- ENROLLED, DROPPED, COMPLETED, WITHDRAWN
    GRADE VARCHAR(2),
    ATTENDANCE_PERCENTAGE DECIMAL(5,2),
    MIDTERM_SCORE INT,
    FINAL_SCORE INT,
    PAYMENT_STATUS VARCHAR(20),
    PAYMENT_AMOUNT DECIMAL(10,2),
    PAYMENT_DATE DATE,
    WAITLIST_POSITION INT,
    NOTES TEXT                              -- Unnecessary column
);

INSERT INTO ENROLLMENTS (ENROLLMENT_KEY, STUDENT_ID_REF, STUDENT_NUMBER, COURSE_CODE_REF, COURSE_NUMBER_FK, ENROLLMENT_DATE, STATUS, GRADE, ATTENDANCE_PERCENTAGE, MIDTERM_SCORE, FINAL_SCORE, PAYMENT_STATUS, PAYMENT_AMOUNT, PAYMENT_DATE, WAITLIST_POSITION, NOTES) VALUES
('ENR001', 'STU001', 'STU001', 'CS101', 'CS101', '2023-08-20', 'COMPLETED', 'A', 95.5, 92, 95, 'PAID', 2500, '2023-08-15', NULL, NULL),
('ENR002', 'STU001', 'STU001', 'CS201', 'CS201', '2023-08-20', 'ENROLLED', NULL, 88.0, 85, NULL, 'PAID', 2500, '2023-08-16', NULL, NULL),
('ENR003', 'STU002', 'STU002', 'MATH101', 'MATH101', '2023-08-19', 'COMPLETED', 'A', 98.0, 95, 98, 'PAID', 2500, '2023-08-14', NULL, NULL),
('ENR004', 'STU002', 'STU002', 'MATH201', 'MATH201', '2023-08-19', 'COMPLETED', 'A-', 92.5, 88, 90, 'PAID', 2000, '2023-08-15', NULL, NULL),
('ENR005', 'STU003', 'STU003', 'BIO101', 'BIO101', '2023-08-21', 'COMPLETED', 'B+', 85.0, 82, 86, 'PAID', 2500, '2023-08-17', NULL, NULL),
('ENR006', 'STU004', 'STU004', 'CHEM101', 'CHEM101', '2023-08-19', 'COMPLETED', 'A-', 93.5, 90, 92, 'PAID', 2500, '2023-08-14', NULL, NULL),
('ENR007', 'STU004', 'STU004', 'CHEM201', 'CHEM201', '2023-08-19', 'ENROLLED', NULL, 90.0, 88, NULL, 'PAID', 2500, '2023-08-15', NULL, NULL),
('ENR008', 'STU005', 'STU005', 'PHYS101', 'PHYS101', '2022-08-22', 'COMPLETED', 'B', 78.0, 75, 80, 'PAID', 2500, '2022-08-18', NULL, NULL),
('ENR009', 'STU006', 'STU006', 'CS101', 'CS101', '2023-08-20', 'COMPLETED', 'A', 97.0, 94, 97, 'PAID', 2500, '2023-08-15', NULL, ' Scholarship recipient'),
('ENR010', 'STU006', 'STU006', 'CS301', 'CS301', '2023-08-20', 'ENROLLED', NULL, 95.0, 92, NULL, 'PAID', 2000, '2023-08-16', NULL, NULL),
('ENR011', 'STU007', 'STU007', 'ENG101', 'ENG101', '2023-08-21', 'DROPPED', NULL, NULL, NULL, NULL, 'REFUNDED', 0, NULL, NULL, NULL),
('ENR012', 'STU008', 'STU008', 'MATH101', 'MATH101', '2023-08-20', 'COMPLETED', 'B', 80.0, 78, 82, 'PAID', 2500, '2023-08-15', NULL, NULL),
('ENR013', 'STU009', 'STU009', 'BIO101', 'BIO101', '2023-08-19', 'COMPLETED', 'A-', 91.0, 88, 91, 'PAID', 2500, '2023-08-14', NULL, NULL),
('ENR014', 'STU009', 'STU009', 'BIO201', 'BIO201', '2023-08-19', 'COMPLETED', 'A', 94.5, 92, 95, 'PAID', 2500, '2023-08-15', NULL, NULL),
('ENR015', 'STU010', 'STU010', 'ENG101', 'ENG101', '2021-08-22', 'COMPLETED', 'A', 96.0, 94, 97, 'PAID', 2000, '2021-08-18', NULL, 'Dean''s List'),
('ENR016', 'STU011', 'STU011', 'CS101', 'CS101', '2024-08-21', 'ENROLLED', NULL, 75.0, 72, NULL, 'PENDING', 2500, NULL, NULL, NULL),
('ENR017', 'STU012', 'STU012', 'ENG101', 'ENG101', '2023-08-20', 'COMPLETED', 'B+', 87.0, 84, 88, 'PAID', 2000, '2023-08-15', NULL, NULL),
('ENR018', 'STU012', 'STU012', 'PHYS101', 'PHYS101', '2023-08-20', 'WITHDRAWN', 'W', 20.0, NULL, NULL, 'REFUNDED', 2500, '2023-09-15', NULL, 'Medical withdrawal'),
('ENR019', 'STU013', 'STU013', 'MATH101', 'MATH101', '2023-08-21', 'COMPLETED', 'C+', 65.0, 62, 68, 'PAID', 2500, '2023-08-16', NULL, NULL),
('ENR020', 'STU014', 'STU014', 'MATH201', 'MATH201', '2023-08-20', 'COMPLETED', 'A-', 93.0, 90, 93, 'PAID', 2000, '2023-08-15', NULL, NULL),
('ENR021', 'STU014', 'STU014', 'CS301', 'CS301', '2023-08-20', 'ENROLLED', NULL, 89.0, 86, NULL, 'PAID', 2000, '2023-08-16', NULL, NULL),
('ENR022', 'STU015', 'STU015', 'PHYS101', 'PHYS101', '2023-08-19', 'COMPLETED', 'B+', 85.5, 83, 87, 'PAID', 2500, '2023-08-14', NULL, NULL);


-- ============================================================================
-- TABLE 6: GRADES
-- Issues: ACADEMIC_RECORD_ID vs STUDENT_KEY, COURSE_NUMBER vs COURSE_CODE
-- ============================================================================
DROP TABLE IF EXISTS GRADES;
CREATE TABLE GRADES (
    ACADEMIC_RECORD_ID VARCHAR(15),
    STUDENT_KEY VARCHAR(10),
    STUDENT_ID_MAPPING VARCHAR(10),        -- Redundant with STUDENT_KEY
    COURSE_NUMBER VARCHAR(15),
    COURSE_CODE_FK VARCHAR(15),            -- Redundant with COURSE_NUMBER
    GRADE_LETTER VARCHAR(2),
    GRADE_POINTS DECIMAL(3,2),
    SEMESTER VARCHAR(20),
    YEAR INT,
    ATTEMPT_NUMBER INT,
    CREDITS_EARNED INT,
    GPA_POINTS DECIMAL(4,2),
    EXAM_DATE DATE,
    PASS_FAIL_STATUS VARCHAR(10),
    INCOMPLETE_FLAG VARCHAR(1),
    COMPLETION_DATE DATE,
    AUDIT_FLAG VARCHAR(1)
);

INSERT INTO GRADES (ACADEMIC_RECORD_ID, STUDENT_KEY, STUDENT_ID_MAPPING, COURSE_NUMBER, COURSE_CODE_FK, GRADE_LETTER, GRADE_POINTS, SEMESTER, YEAR, ATTEMPT_NUMBER, CREDITS_EARNED, GPA_POINTS, EXAM_DATE, PASS_FAIL_STATUS, INCOMPLETE_FLAG, COMPLETION_DATE, AUDIT_FLAG) VALUES
('ACD001', 'STU001', 'STU001', 'CS101', 'CS101', 'A', 4.00, 'Fall', 2023, 1, 4, 16.00, '2023-12-15', NULL, NULL, NULL, NULL),
('ACD002', 'STU001', 'STU001', 'CS201', 'CS201', 'B+', 3.33, 'Fall', 2023, 1, 4, 13.32, NULL, NULL, NULL, NULL, NULL),
('ACD003', 'STU002', 'STU002', 'MATH101', 'MATH101', 'A', 4.00, 'Fall', 2023, 1, 4, 16.00, '2023-12-14', NULL, NULL, NULL, NULL),
('ACD004', 'STU002', 'STU002', 'MATH201', 'MATH201', 'A-', 3.67, 'Fall', 2023, 1, 3, 11.01, '2023-12-16', NULL, NULL, NULL, NULL),
('ACD005', 'STU003', 'STU003', 'BIO101', 'BIO101', 'B+', 3.33, 'Fall', 2023, 1, 4, 13.32, '2023-12-15', NULL, NULL, NULL, NULL),
('ACD006', 'STU004', 'STU004', 'CHEM101', 'CHEM101', 'A-', 3.67, 'Fall', 2023, 1, 4, 14.68, '2023-12-14', NULL, NULL, NULL, NULL),
('ACD007', 'STU004', 'STU004', 'CHEM201', 'CHEM201', NULL, NULL, 'Fall', 2023, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),  -- IN PROGRESS
('ACD008', 'STU005', 'STU005', 'PHYS101', 'PHYS101', 'B', 3.00, 'Fall', 2022, 1, 4, 12.00, '2022-12-10', NULL, NULL, NULL, NULL),
('ACD009', 'STU006', 'STU006', 'CS101', 'CS101', 'A', 4.00, 'Fall', 2023, 1, 4, 16.00, '2023-12-15', NULL, NULL, NULL, NULL),
('ACD010', 'STU006', 'STU006', 'CS301', 'CS301', NULL, NULL, 'Fall', 2023, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),  -- IN PROGRESS
('ACD011', 'STU008', 'STU008', 'MATH101', 'MATH101', 'B', 3.00, 'Fall', 2023, 1, 4, 12.00, '2023-12-14', NULL, NULL, NULL, NULL),
('ACD012', 'STU009', 'STU009', 'BIO101', 'BIO101', 'A-', 3.67, 'Fall', 2023, 1, 4, 14.68, '2023-12-15', NULL, NULL, NULL, NULL),
('ACD013', 'STU009', 'STU009', 'BIO201', 'BIO201', 'A', 4.00, 'Fall', 2023, 1, 4, 16.00, '2023-12-16', NULL, NULL, NULL, NULL),
('ACD014', 'STU010', 'STU010', 'ENG101', 'ENG101', 'A', 4.00, 'Fall', 2021, 1, 3, 12.00, '2021-12-12', NULL, NULL, NULL, NULL),
('ACD015', 'STU012', 'STU012', 'ENG101', 'ENG101', 'B+', 3.33, 'Fall', 2023, 1, 3, 9.99, '2023-12-14', NULL, NULL, NULL, NULL),
('ACD016', 'STU013', 'STU013', 'MATH101', 'MATH101', 'C+', 2.33, 'Fall', 2023, 1, 4, 9.32, '2023-12-15', NULL, NULL, NULL, NULL),
('ACD017', 'STU014', 'STU014', 'MATH201', 'MATH201', 'A-', 3.67, 'Fall', 2023, 1, 3, 11.01, '2023-12-14', NULL, NULL, NULL, NULL),
('ACD018', 'STU015', 'STU015', 'PHYS101', 'PHYS101', 'B+', 3.33, 'Fall', 2023, 1, 4, 13.32, '2023-12-15', NULL, NULL, NULL, NULL),
('ACD019', 'STU001', 'STU001', 'CS101', 'CS101', 'A', 4.00, 'Fall', 2023, 2, 4, 16.00, '2024-05-20', NULL, NULL, NULL, NULL),  -- RETAKE
('ACD020', 'STU007', 'STU007', 'ENG101', 'ENG101', 'F', 0.00, 'Fall', 2023, 1, 0, 0.00, NULL, NULL, NULL, NULL, NULL);  -- FAILED


-- ============================================================================
-- TABLE 7: ADVISORS
-- Issues: ADVISOR_ID vs ADVISOR_CODE, DEPARTMENT_REF vs DEPT_ID
-- ============================================================================
DROP TABLE IF EXISTS ADVISORS;
CREATE TABLE ADVISORS (
    ADVISOR_ID VARCHAR(10),
    ADVISOR_CODE VARCHAR(10),              -- Redundant with ADVISOR_ID
    ADVISOR_NAME VARCHAR(100),
    FIRST_NAME VARCHAR(50),
    LAST_NAME VARCHAR(50),
    EMAIL VARCHAR(100),
    PHONE VARCHAR(20),
    DEPARTMENT_REF VARCHAR(10),
    DEPARTMENT_ASSIGNMENT VARCHAR(10),     -- Redundant with DEPARTMENT_REF
    OFFICE_LOCATION VARCHAR(50),
    OFFICE_BUILDING VARCHAR(50),          -- Redundant with OFFICE_LOCATION
    HIRE_DATE DATE,
    ADVISOR_TYPE VARCHAR(20),              -- Faculty, Professional
    MAX_ADVISEES INT,
    CURRENT_ADVISEES INT,                  -- Denormalized
    SPECIALIZATION VARCHAR(200)            -- Unnecessary column
);

INSERT INTO ADVISORS (ADVISOR_ID, ADVISOR_CODE, ADVISOR_NAME, FIRST_NAME, LAST_NAME, EMAIL, PHONE, DEPARTMENT_REF, DEPARTMENT_ASSIGNMENT, OFFICE_LOCATION, OFFICE_BUILDING, HIRE_DATE, ADVISOR_TYPE, MAX_ADVISEES, CURRENT_ADVISEES, SPECIALIZATION) VALUES
('ADV001', 'ADV001', 'Dr. Nancy White', 'Nancy', 'White', 'nwhite@university.edu', '617-555-3001', 'CS', 'CS', 'SCI-310', 'Science Building', '2010-08-15', 'Professional', 25, 22, 'Academic Advising'),
('ADV002', 'ADV002', 'Dr. Kevin Clark', 'Kevin', 'Clark', 'kclark@university.edu', '617-555-3002', 'MATH', 'MATH', 'LIB-410', 'Library', '2012-01-20', 'Faculty', 15, 12, 'Mathematics Education'),
('ADV003', 'ADV003', 'Dr. Sandra Lewis', 'Sandra', 'Lewis', 'slewis@university.edu', '617-555-3003', 'BIO', 'BIO', 'SCI-410', 'Science Building', '2008-08-25', 'Faculty', 20, 18, 'Biology'),
('ADV004', 'ADV004', 'Dr. Ronald Hall', 'Ronald', 'Hall', 'rhall@university.edu', '617-555-3004', 'CHEM', 'CHEM', 'SCI-510', 'Science Building', '2015-01-10', 'Faculty', 18, 15, 'Chemistry'),
('ADV005', 'ADV005', 'Dr. Betty Young', 'Betty', 'Young', 'byoung@university.edu', '617-555-3005', 'PHYS', 'PHYS', 'SCI-610', 'Science Building', '2011-08-20', 'Faculty', 15, 10, 'Physics'),
('ADV006', 'ADV006', 'Dr. George King', 'George', 'King', 'gking@university.edu', '617-555-3006', 'ENG', 'ENG', 'ART-210', 'Arts Building', '2013-01-15', 'Professional', 20, 14, 'Writing Center'),
('ADV007', 'ADV007', 'Dr. Karen Wright', 'Karen', 'Wright', 'kwright@university.edu', '617-555-3007', 'CS', 'CS', 'SCI-311', 'Science Building', '2018-08-30', 'Professional', 25, 20, 'Computer Science'),
('ADV008', 'ADV008', 'Dr. Steven Scott', 'Steven', 'Scott', 'sscott@university.edu', NULL, 'MATH', 'MATH', 'LIB-411', 'Library', '2020-08-25', 'Faculty', 12, 8, NULL);  -- NULLs


-- ============================================================================
-- TABLE 8: BUILDINGS
-- Issues: BUILDING_ID vs BUILDING_CODE, unnecessary columns
-- ============================================================================
DROP TABLE IF EXISTS BUILDINGS;
CREATE TABLE BUILDINGS (
    BUILDING_ID VARCHAR(10),
    BUILDING_CODE VARCHAR(10),             -- Redundant with BUILDING_ID
    BUILDING_NAME VARCHAR(100),
    ADDRESS VARCHAR(200),
    CITY VARCHAR(50),
    STATE VARCHAR(50),
    ZIP_CODE VARCHAR(20),
    FLOORS INT,
    FLOOR_COUNT INT,                      -- Redundant with FLOORS
    YEAR_BUILT INT,
    CONSTRUCTION_YEAR INT,                -- Redundant with YEAR_BUILT
    BUILDING_TYPE VARCHAR(50),
    CAMPUS_SECTION VARCHAR(50),
    SQUARE_FOOTAGE INT,                   -- Unnecessary column
    PARKING_SPACES INT,                   -- Unnecessary column
    ELEVATOR_COUNT INT,                   -- Unnecessary column
    ACCESSIBILITY_RATING VARCHAR(10)       -- Unnecessary column
);

INSERT INTO BUILDINGS (BUILDING_ID, BUILDING_CODE, BUILDING_NAME, ADDRESS, CITY, STATE, ZIP_CODE, FLOORS, FLOOR_COUNT, YEAR_BUILT, CONSTRUCTION_YEAR, BUILDING_TYPE, CAMPUS_SECTION, SQUARE_FOOTAGE, PARKING_SPACES, ELEVATOR_COUNT, ACCESSIBILITY_RATING) VALUES
('SCI', 'SCI', 'Science Building', '100 University Drive', 'Boston', 'MA', '02115', 4, 4, 1995, 1995, 'Academic', 'North Campus', 150000, 200, 3, 'Excellent'),
('LIB', 'LIB', 'Library', '200 University Avenue', 'Boston', 'MA', '02115', 5, 5, 1980, 1980, 'Academic', 'Central Campus', 200000, 50, 4, 'Excellent'),
('ENG', 'ENG', 'Engineering Building', '300 Technology Way', 'Boston', 'MA', '02115', 3, 3, 2005, 2005, 'Academic', 'East Campus', 120000, 150, 2, 'Good'),
('ART', 'ART', 'Arts Building', '400 Creative Lane', 'Boston', 'MA', '02115', 2, 2, 1970, 1970, 'Academic', 'West Campus', 80000, 75, 1, 'Fair'),
('ADM', 'ADM', 'Administration Building', '500 Main Street', 'Boston', 'MA', '02115', 4, 4, 1965, 1965, 'Administrative', 'Central Campus', 60000, 100, 2, 'Excellent'),
('GYM', 'GYM', 'Recreation Center', '600 Sports Boulevard', 'Boston', 'MA', '02115', 2, 2, 2010, 2010, 'Athletic', 'South Campus', 100000, 300, 1, 'Excellent'),
('DORM', 'DORM', 'Dormitory Hall', '700 Residential Circle', 'Boston', 'MA', '02115', 6, 6, 1998, 1998, 'Residential', 'North Campus', 180000, 50, 3, 'Good'),
('CAF', 'CAF', 'Cafeteria', '800 Dining Court', 'Boston', 'MA', '02115', 1, 1, 2015, 2015, 'Dining', 'Central Campus', 25000, 20, 0, 'Excellent');


-- ============================================================================
-- TABLE 9: SCHEDULE
-- Issues: Multiple foreign key names (CLASS_SECTION, COURSE_ID_REF, INSTRUCTOR_FK)
-- ============================================================================
DROP TABLE IF EXISTS SCHEDULE;
CREATE TABLE SCHEDULE (
    SCHEDULE_ID VARCHAR(15),
    CLASS_SECTION VARCHAR(15),
    CLASS_NUMBER VARCHAR(15),              -- Redundant with CLASS_SECTION
    COURSE_ID_REF VARCHAR(15),
    COURSE_CODE_FK VARCHAR(15),           -- Redundant with COURSE_ID_REF
    INSTRUCTOR_FK VARCHAR(10),
    INSTRUCTOR_ID_REF VARCHAR(10),        -- Redundant with INSTRUCTOR_FK
    ROOM_NUMBER VARCHAR(20),
    BUILDING_ID_REF VARCHAR(10),
    DAYS VARCHAR(20),
    TIME_START TIME,
    TIME_END TIME,
    SEMESTER VARCHAR(20),
    YEAR INT,
    CAPACITY_MAX INT,
    ENROLLMENT_COUNT INT,                 -- Denormalized
    WAITLIST_CAPACITY INT,
    SECTION_TYPE VARCHAR(20),             -- Lecture, Lab, Seminar
    DELIVERY_MODE VARCHAR(20),            -- In-person, Online, Hybrid
    FIRST_DAY DATE,
    LAST_DAY DATE,
    EXAM_DATE DATE                        -- Unnecessary column
);

INSERT INTO SCHEDULE (SCHEDULE_ID, CLASS_SECTION, CLASS_NUMBER, COURSE_ID_REF, COURSE_CODE_FK, INSTRUCTOR_FK, INSTRUCTOR_ID_REF, ROOM_NUMBER, BUILDING_ID_REF, DAYS, TIME_START, TIME_END, SEMESTER, YEAR, CAPACITY_MAX, ENROLLMENT_COUNT, WAITLIST_CAPACITY, SECTION_TYPE, DELIVERY_MODE, FIRST_DAY, LAST_DAY, EXAM_DATE) VALUES
('SCH001', 'CS101-01', 'CS101-01', 'CS101', 'CS101', 'FAC001', 'FAC001', 'SCI-101', 'SCI', 'MWF', '09:00:00', '10:15:00', 'Fall', 2023, 35, 32, 5, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-18'),
('SCH002', 'CS201-01', 'CS201-01', 'CS201', 'CS201', 'FAC002', 'FAC002', 'SCI-102', 'SCI', 'TTh', '10:30:00', '12:00:00', 'Fall', 2023, 30, 28, 3, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-19'),
('SCH003', 'CS301-01', 'CS301-01', 'CS301', 'CS301', 'FAC003', 'FAC003', 'SCI-103', 'SCI', 'MWF', '11:00:00', '12:15:00', 'Fall', 2023, 25, 22, 2, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-20'),
('SCH004', 'MATH101-01', 'MATH101-01', 'MATH101', 'MATH101', 'FAC004', 'FAC004', 'LIB-201', 'LIB', 'MWF', '08:00:00', '09:15:00', 'Fall', 2023, 40, 38, 5, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-16'),
('SCH005', 'MATH101-02', 'MATH101-02', 'MATH101', 'MATH101', 'FAC004', 'FAC004', 'LIB-202', 'LIB', 'TTh', '14:00:00', '15:30:00', 'Fall', 2023, 40, 35, 3, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-16'),
('SCH006', 'MATH201-01', 'MATH201-01', 'MATH201', 'MATH201', 'FAC005', 'FAC005', 'LIB-203', 'LIB', 'MWF', '10:00:00', '11:15:00', 'Fall', 2023, 30, 25, 2, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-18'),
('SCH007', 'BIO101-01', 'BIO101-01', 'BIO101', 'BIO101', 'FAC006', 'FAC006', 'SCI-201', 'SCI', 'MWF', '13:00:00', '14:15:00', 'Fall', 2023, 35, 35, 0, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-19'),
('SCH008', 'BIO201-01', 'BIO201-01', 'BIO201', 'BIO201', 'FAC007', 'FAC007', 'SCI-202', 'SCI', 'TTh', '09:00:00', '10:30:00', 'Fall', 2023, 30, 27, 2, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-20'),
('SCH009', 'CHEM101-01', 'CHEM101-01', 'CHEM101', 'CHEM101', 'FAC008', 'FAC008', 'SCI-301', 'SCI', 'MWF', '08:00:00', '09:15:00', 'Fall', 2023, 32, 30, 2, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-16'),
('SCH010', 'CHEM201-01', 'CHEM201-01', 'CHEM201', 'CHEM201', 'FAC009', 'FAC009', 'SCI-302', 'SCI', 'TTh', '13:00:00', '14:30:00', 'Fall', 2023, 28, 26, 1, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-19'),
('SCH011', 'PHYS101-01', 'PHYS101-01', 'PHYS101', 'PHYS101', 'FAC010', 'FAC010', 'SCI-401', 'SCI', 'MWF', '14:00:00', '15:15:00', 'Fall', 2023, 35, 33, 2, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-18'),
('SCH012', 'ENG101-01', 'ENG101-01', 'ENG101', 'ENG101', 'FAC011', 'FAC011', 'ART-101', 'ART', 'MWF', '09:00:00', '10:15:00', 'Fall', 2023, 25, 23, 1, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-16'),
('SCH013', 'CS401-01', 'CS401-01', 'CS401', 'CS401', 'FAC002', 'FAC002', 'SCI-104', 'SCI', 'TTh', '16:00:00', '17:30:00', 'Fall', 2023, 20, 15, 0, 'Lecture', 'Hybrid', '2023-09-01', '2023-12-15', '2023-12-20'),
('SCH014', 'CS101-L01', 'CS101-L01', 'CS101', 'CS101', 'FAC013', 'FAC013', 'SCI-105', 'SCI', 'W', '14:00:00', '16:00:00', 'Fall', 2023, 20, 18, 2, 'Lab', 'In-person', '2023-09-01', '2023-12-15', NULL),
('SCH015', 'MATH301-01', 'MATH301-01', 'MATH301', 'MATH301', 'FAC005', 'FAC005', 'LIB-204', 'LIB', 'TTh', '11:00:00', '12:30:00', 'Fall', 2023, 25, NULL, 0, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-19'),
('SCH016', 'PHYS201-01', 'PHYS201-01', 'PHYS201', 'PHYS201', 'FAC010', 'FAC010', 'SCI-402', 'SCI', 'TTh', '15:00:00', '16:30:00', 'Fall', 2023, 30, NULL, 0, 'Lecture', 'In-person', '2023-09-01', '2023-12-15', '2023-12-18');


-- ============================================================================
-- TABLE 10: FINANCIAL_AID
-- Issues: STUDENT_IDENTIFIER vs STUDENT_ID, mismatched naming
-- ============================================================================
DROP TABLE IF EXISTS FINANCIAL_AID;
CREATE TABLE FINANCIAL_AID (
    AID_ID VARCHAR(15),
    FINANCIAL_AID_KEY VARCHAR(15),         -- Redundant with AID_ID
    STUDENT_IDENTIFIER VARCHAR(10),
    STUDENT_REF VARCHAR(10),               -- Redundant with STUDENT_IDENTIFIER
    AID_TYPE VARCHAR(50),
    AID_CATEGORY VARCHAR(50),              -- Redundant with AID_TYPE
    AMOUNT DECIMAL(10,2),
    AWARD_YEAR INT,
    ACADEMIC_YEAR VARCHAR(20),            -- Redundant with AWARD_YEAR
    SEMESTER VARCHAR(20),
    STATUS VARCHAR(20),
    APPLICATION_STATUS VARCHAR(20),       -- Redundant with STATUS
    APPLICATION_DATE DATE,
    DISBURSEMENT_DATE DATE,
    DISBURSEMENT_AMOUNT DECIMAL(10,2),
    DISBURSEMENT_NUMBER INT,
    FUND_SOURCE VARCHAR(100),
    FUNDING_AGENCY VARCHAR(100),          -- Redundant with FUND_SOURCE
    GPA_REQUIREMENT DECIMAL(3,2),
    MAJOR_RESTRICTION VARCHAR(100),       -- Unnecessary column
    RENEWAL_ELIGIBLE VARCHAR(1),
    NOTES TEXT,
    CONTACT_PERSON VARCHAR(100),           -- Unnecessary column
    CONTACT_EMAIL VARCHAR(100)             -- Unnecessary column
);

INSERT INTO FINANCIAL_AID (AID_ID, FINANCIAL_AID_KEY, STUDENT_IDENTIFIER, STUDENT_REF, AID_TYPE, AID_CATEGORY, AMOUNT, AWARD_YEAR, ACADEMIC_YEAR, SEMESTER, STATUS, APPLICATION_STATUS, APPLICATION_DATE, DISBURSEMENT_DATE, DISBURSEMENT_AMOUNT, DISBURSEMENT_NUMBER, FUND_SOURCE, FUNDING_AGENCY, GPA_REQUIREMENT, MAJOR_RESTRICTION, RENEWAL_ELIGIBLE, NOTES, CONTACT_PERSON, CONTACT_EMAIL) VALUES
('AID001', 'AID001', 'STU001', 'STU001', 'Scholarship', 'Merit-based', 15000, 2023, '2023-2024', 'Fall/Spring', 'ACTIVE', 'ACTIVE', '2023-01-15', '2023-09-01', 7500, 1, 'University Endowment', 'University Endowment', 3.50, NULL, 'Y', 'Dean''s List recipient', NULL, NULL),
('AID002', 'AID002', 'STU002', 'STU002', 'Fellowship', 'Merit-based', 20000, 2023, '2023-2024', 'Fall/Spring', 'ACTIVE', 'ACTIVE', '2023-02-01', '2023-09-01', 10000, 1, 'Graduate School', 'Graduate School', 3.80, NULL, 'Y', 'Research assistantship', NULL, NULL),
('AID003', 'AID003', 'STU003', 'STU003', 'Grant', 'Need-based', 5500, 2023, '2023-2024', 'Fall/Spring', 'ACTIVE', 'ACTIVE', '2023-03-10', '2023-09-01', 2750, 1, 'Federal Pell Grant', 'Federal Government', NULL, NULL, 'Y', NULL, NULL, NULL),
('AID004', 'AID004', 'STU004', 'STU004', 'Scholarship', 'Merit-based', 12000, 2023, '2023-2024', 'Fall/Spring', 'ACTIVE', 'ACTIVE', '2023-01-20', '2023-09-01', 6000, 1, 'Chemistry Department', 'Chemistry Department', 3.30, 'Chemistry', 'Y', NULL, NULL, NULL),
('AID005', 'AID005', 'STU005', 'STU005', 'Loan', 'Federal', 5500, 2022, '2022-2023', 'Fall/Spring', 'REPAID', 'REPAID', '2022-02-15', '2022-09-01', 2750, 1, 'Federal Direct Loan', 'Federal Government', NULL, NULL, 'N', NULL, NULL, NULL),
('AID006', 'AID006', 'STU006', 'STU006', 'Scholarship', 'Merit-based', 18000, 2023, '2023-2024', 'Fall/Spring', 'ACTIVE', 'ACTIVE', '2023-01-10', '2023-09-01', 9000, 1, 'Computer Science Dept', 'Computer Science Dept', 3.70, 'Computer Science', 'Y', 'Computer Science Scholarship', NULL, NULL),
('AID007', 'AID007', 'STU007', 'STU007', 'Grant', 'Need-based', 3000, 2023, '2023-2024', 'Fall', 'SUSPENDED', 'SUSPENDED', '2023-03-15', NULL, NULL, NULL, 'Federal SEOG', 'Federal Government', NULL, NULL, 'N', 'Academic probation - aid suspended', NULL, NULL),
('AID008', 'AID008', 'STU008', 'STU008', 'Work-Study', 'Need-based', 4000, 2023, '2023-2024', 'Fall/Spring', 'ACTIVE', 'ACTIVE', '2023-04-01', '2023-09-15', 500, 1, 'Federal Work Study', 'Federal Government', NULL, NULL, 'Y', 'Library assistant', NULL, NULL),
('AID009', 'AID009', 'STU009', 'STU009', 'Scholarship', 'Merit-based', 10000, 2023, '2023-2024', 'Fall/Spring', 'ACTIVE', 'ACTIVE', '2023-02-20', '2023-09-01', 5000, 1, 'Biology Department', 'Biology Department', 3.50, 'Biology', 'Y', NULL, NULL, NULL),
('AID010', 'AID010', 'STU010', 'STU010', 'Scholarship', 'Merit-based', 8000, 2021, '2021-2022', 'Fall/Spring', 'COMPLETED', 'COMPLETED', '2021-01-25', '2021-09-01', 4000, 1, 'English Department', 'English Department', 3.70, 'English', 'N', 'Graduated', NULL, NULL),
('AID011', 'AID011', 'STU011', 'STU011', 'Loan', 'Federal', 3500, 2024, '2024-2025', 'Fall/Spring', 'PENDING', 'PENDING', '2024-03-01', NULL, NULL, NULL, 'Federal Direct Loan', 'Federal Government', NULL, NULL, 'N', NULL, NULL, NULL),
('AID012', 'AID012', 'STU012', 'STU012', 'Grant', 'Need-based', 4500, 2023, '2023-2024', 'Fall/Spring', 'ACTIVE', 'ACTIVE', '2023-03-20', '2023-09-01', 2250, 1, 'Federal Pell Grant', 'Federal Government', NULL, NULL, 'Y', NULL, NULL, NULL),
('AID013', 'AID013', 'STU013', 'STU013', 'Scholarship', 'Merit-based', 5000, 2023, '2023-2024', 'Fall', 'CANCELLED', 'CANCELLED', '2023-02-10', NULL, NULL, NULL, 'University General', 'University', 3.00, NULL, 'N', 'On leave - aid cancelled', NULL, NULL),
('AID014', 'AID014', 'STU014', 'STU014', 'Fellowship', 'Merit-based', 15000, 2023, '2023-2024', 'Fall/Spring', 'ACTIVE', 'ACTIVE', '2023-01-30', '2023-09-01', 7500, 1, 'Mathematics Department', 'Mathematics Department', 3.60, NULL, 'Y', NULL, NULL, NULL),
('AID015', 'AID015', 'STU015', 'STU015', 'Grant', 'Need-based', 6000, 2023, '2023-2024', 'Fall/Spring', 'ACTIVE', 'ACTIVE', '2023-03-05', '2023-09-01', 3000, 1, 'Federal Pell Grant', 'Federal Government', NULL, NULL, 'Y', NULL, NULL, NULL),
('AID016', 'AID016', 'STU002', 'STU002', 'Loan', 'Federal', 3500, 2023, '2023-2024', 'Fall/Spring', 'ACTIVE', 'ACTIVE', '2023-02-28', '2023-09-01', 1750, 1, 'Federal Direct Loan', 'Federal Government', NULL, NULL, 'N', 'Supplementary loan', NULL, NULL);


-- ============================================================================
-- RELATIONSHIP MAPPING NOTES (Not enforced by DB - for Data Detective to discover)
-- ============================================================================
/*
RELATIONSHIP TYPES IN THIS DATASET:

ONE-TO-MANY:
- STUDENTS -> ENROLLMENTS (1 Student has many Enrollments)
- STUDENTS -> GRADES (1 Student has many Grades)
- STUDENTS -> FINANCIAL_AID (1 Student has many Financial Aid records)
- DEPARTMENTS -> COURSES (1 Department offers many Courses)
- DEPARTMENTS -> FACULTY (1 Department has many Faculty members)
- BUILDINGS -> SCHEDULE (1 Building hosts many Schedule entries)

MANY-TO-MANY (via junction tables):
- STUDENTS <-> COURSES via ENROLLMENTS
- STUDENTS <-> FACULTY via ENROLLMENTS and SCHEDULE

ONE-TO-ONE:
- STUDENTS -> ADVISORS (Each student has one primary advisor)
- FACULTY -> DEPARTMENTS (Each faculty member belongs to one department - technically 1:1 in this schema)

COLUMN MISMATCHES (for Data Detective to identify):
- STUDENT_ID vs STUDENT_ID_REF vs STUDENT_KEY vs STUDENT_IDENTIFIER vs STUDENT_NUMBER
- COURSE_CODE vs COURSE_NUMBER vs COURSE_ID_REF vs COURSE_CODE_FK
- FACULTY_ID vs INSTRUCTOR_ID vs INSTRUCTOR_FK vs INSTRUCTOR_ID_REF
- DEPT_ID vs DEPARTMENT_CODE vs DEPARTMENT_REF vs DEPARTMENT_ASSIGNMENT
- BUILDING_ID vs BUILDING_CODE vs BUILDING_ID_REF
- ADVISOR_ID vs ADVISOR_CODE

INTENTIONAL DATA ISSUES:
- Duplicate rows in every table
- NULL values in various columns
- Unnecessary/denormalized columns
- Inconsistent naming conventions
- Same department code used for different departments (Engineering/English)
- Same building code used with different names
- Data that looks related but isn't explicitly connected
*/
