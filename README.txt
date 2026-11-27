1: Create Database
CREATE DATABASE college_management;

USE college_management;

2: Create Tables
Indha project-la 5 main tables use pannuvom.

1. Departments Table

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    hod_name VARCHAR(100)
);

2. Students Table

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

3. Student Profiles Table

One-to-One relationship demonstrate panna indha table use pannuvom.
CREATE TABLE student_profiles (
    profile_id INT PRIMARY KEY,
    student_id INT UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(200),
    date_of_birth DATE,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);

4. Courses Table

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    course_fee DECIMAL(10,2)
);

5. Enrollments Table
Students multiple courses join pannalam. Oru course-la multiple students irukkalam.

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    status VARCHAR(30),
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);

3: Insert Sample Data
Departments

INSERT INTO departments VALUES
(1, 'Computer Science', 'Ramesh'),
(2, 'Information Technology', 'Kumar'),
(3, 'Commerce', 'Priya'),
(4, 'Mathematics', 'Anitha');

Students

INSERT INTO students VALUES
(101, 'Arun', 'arun@gmail.com', 1),
(102, 'Priya', 'priya@gmail.com', 1),
(103, 'Rahul', 'rahul@gmail.com', 2),
(104, 'Divya', 'divya@gmail.com', 3),
(105, 'Karthik', 'karthik@gmail.com', 2);

Student Profiles

INSERT INTO student_profiles VALUES
(1, 101, '9876543210', 'Chennai', '2005-05-10'),
(2, 102, '9876543211', 'Madurai', '2005-08-15'),
(3, 103, '9876543212', 'Coimbatore', '2004-10-20'),
(4, 104, '9876543213', 'Trichy', '2005-02-12'),
(5, 105, '9876543214', 'Salem', '2004-12-05');

Courses

INSERT INTO courses VALUES
(201, 'Python Full Stack', 15000),
(202, 'Java Programming', 12000),
(203, 'Web Development', 10000),
(204, 'Database Management', 8000);

Enrollments

INSERT INTO enrollments VALUES
(1, 101, 201, '2026-01-10', 'Completed'),
(2, 101, 203, '2026-01-15', 'Active'),
(3, 102, 201, '2026-02-01', 'Active'),
(4, 103, 202, '2026-02-05', 'Completed'),
(5, 103, 204, '2026-02-10', 'Active'),
(6, 104, 203, '2026-03-01', 'Active'),
(7, 105, 201, '2026-03-05', 'Active'),
(8, 105, 202, '2026-03-10', 'Completed');

4: Relationships Between Tables

1. One-to-One Relationship
Meaning: One student has one profile, and one profile belongs to one student.

Example:

- Student Arun → Arun's Profile
- Student Priya → Priya's Profile

SELECT 
    s.student_name,
    sp.phone,
    sp.address
FROM students s
INNER JOIN student_profiles sp
ON s.student_id = sp.student_id;

Important: UNIQUE constraint on student_id ensures that one student cannot have multiple profiles.

2. One-to-Many Relationship
Meaning: One department can have many students, but each student belongs to one department.

Example:

- Computer Science → Arun, Priya
- Information Technology → Rahul, Karthik

SELECT 
    d.department_name,
    s.student_name
FROM departments d
INNER JOIN students s
ON d.department_id = s.department_id;

3. Many-to-Many Relationship
Meaning: One student can enroll in multiple courses, and one course can have multiple students.

Example:

- Arun → Python, Web Development
- Python → Arun, Priya, Karthik
The enrollments table acts as a bridge table.

SELECT
    s.student_name,
    c.course_name,
    e.enrollment_date,
    e.status
FROM enrollments e
INNER JOIN students s
ON e.student_id = s.student_id
INNER JOIN courses c
ON e.course_id = c.course_id;

5: ER Diagram
ER Diagram means Entity Relationship Diagram.
It visually represents tables and their relationships.

          DEPARTMENTS
               |
               | 1
               |
               | M
            STUDENTS
               |
        _______|_______
        |             |
        | 1           | 1
        |             |
        | 1           | M
 STUDENT_PROFILES  ENROLLMENTS
                       |
                       | M
                       |
                       | 1
                    COURSES

Symbols:

- 1 = One
- M = Many

6: Database Normalization
Normalization means organizing database tables to reduce duplicate data and improve data consistency.

Example: Initially, imagine storing everything in one table.

Student ID	Student Name	Department	Courses
101		Arun		CS		Python, Java
102		Priya		CS		Python
103		Rahul		IT		Java, SQL


Problem: Multiple course values are stored in a single column.

We use normalization to organize this data.

1. First Normal Form 
Rule: Each column should contain only one atomic value. No multiple values in a single cell.

Incorrect:

Student ID	Student Name	Courses
101		Arun		Python, Java


Correct:

Student ID	Student Name	Course
101		Arun		Python
101		Arun		Java


Each cell contains only one value.

2. Second Normal Form (2NF)
Rules:
1. Table must satisfy 1NF.
2. Every non-key column must depend on the complete candidate key, not just part of a composite key.

Example:

Incorrect table:

Student ID	Course ID	Student Name	Course Name
101		201		Arun		Python
101		202		Arun		Java


Here, the combined key is (Student ID, Course ID).

But:

- Student Name depends only on Student ID.
- Course Name depends only on Course ID.
So we separate the data into Students, Courses and Enrollments tables.

3. Third Normal Form (3NF)
Rules:
1. Table must satisfy 2NF.
2. No transitive dependency between non-key columns.

Example:

Incorrect:

Student ID	Student Name	Department ID	Department Name
101		Arun		1		Computer Science
102		Priya		1		Computer Science


Here, Department Name depends on Department ID, not directly on Student ID.

So separate into:

Students Table

Student ID	Student Name	Department ID
101		Arun		1
102		Priya		1


Departments Table

Department ID	Department Name
1		Computer Science


4. BCNF (Boyce-Codd Normal Form)
Rule: Every determinant must be a candidate key.

BCNF is stricter than 3NF.

Example:

Consider a table with:
Student ID	Course	Instructor
101		Python	Ravi
102		Java	Kumar
103		Python	Ravi


Assume:

- Each instructor teaches only one course.
- A course can be taught by multiple instructors.

The dependency Instructor → Course exists, but Instructor is not a candidate key because multiple students can have the same instructor.

This violates BCNF.

We can decompose the table into:

- Instructor_Courses
- Student_Instructors

Remember: BCNF requires every determinant to be a candidate key.

7: Denormalization
Denormalization means combining data from multiple tables to improve read performance, sometimes by intentionally storing duplicate data.

Example:

CREATE TABLE student_course_summary (
    student_id INT,
    student_name VARCHAR(100),
    course_name VARCHAR(100),
    department_name VARCHAR(100)
);

Insert combined data:
INSERT INTO student_course_summary
SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    d.department_name
FROM students s
JOIN departments d
ON s.department_id = d.department_id
JOIN enrollments e
ON s.student_id = e.student_id
JOIN courses c
ON e.course_id = c.course_id;

View the denormalized table:
SELECT * FROM student_course_summary;

Use: Reporting and dashboard applications where reading combined data frequently is useful.

Note: Denormalization can improve read performance but may create duplicate data and update inconsistencies.
Step 8: Referential Integrity
Referential Integrity ensures that relationships between tables remain valid.

Example:

- A student cannot reference a department that doesn't exist.
- An enrollment cannot reference a student or course that doesn't exist.

1. Check Foreign Key Relationship

SELECT
    s.student_name,
    d.department_name
FROM students s
JOIN departments d
ON s.department_id = d.department_id;

2. Try Inserting an Invalid Student

INSERT INTO students
VALUES (106, 'Manoj', 'manoj@gmail.com', 99);

Expected Result: Foreign key constraint error because department ID 99 does not exist.

3. ON DELETE CASCADE Example

Create a separate demonstration table:
CREATE TABLE student_documents (
    document_id INT PRIMARY KEY,
    student_id INT,
    document_name VARCHAR(100),
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
    ON DELETE CASCADE
);

Insert sample data:
INSERT INTO student_documents VALUES
(1, 101, 'Aadhar'),
(2, 102, 'Transfer Certificate');

If a student is deleted, their related documents are automatically deleted:
DELETE FROM students
WHERE student_id = 101;
