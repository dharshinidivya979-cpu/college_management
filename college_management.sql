-- College Management System
-- SQLite-compatible setup script

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS student_documents;
DROP TABLE IF EXISTS student_course_summary;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_profiles;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    hod_name TEXT
);

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT UNIQUE,
    department_id INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE student_profiles (
    profile_id INTEGER PRIMARY KEY,
    student_id INTEGER UNIQUE,
    phone TEXT,
    address TEXT,
    date_of_birth TEXT,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT,
    course_fee REAL
);

CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,
    enrollment_date TEXT,
    status TEXT,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE student_course_summary (
    student_id INTEGER,
    student_name TEXT,
    course_name TEXT,
    department_name TEXT
);

CREATE TABLE student_documents (
    document_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    document_name TEXT,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

INSERT INTO departments VALUES
(1, 'Computer Science', 'Ramesh'),
(2, 'Information Technology', 'Kumar'),
(3, 'Commerce', 'Priya'),
(4, 'Mathematics', 'Anitha');

INSERT INTO students VALUES
(101, 'Arun', 'arun@gmail.com', 1),
(102, 'Priya', 'priya@gmail.com', 1),
(103, 'Rahul', 'rahul@gmail.com', 2),
(104, 'Divya', 'divya@gmail.com', 3),
(105, 'Karthik', 'karthik@gmail.com', 2);

INSERT INTO student_profiles VALUES
(1, 101, '9876543210', 'Chennai', '2005-05-10'),
(2, 102, '9876543211', 'Madurai', '2005-08-15'),
(3, 103, '9876543212', 'Coimbatore', '2004-10-20'),
(4, 104, '9876543213', 'Trichy', '2005-02-12'),
(5, 105, '9876543214', 'Salem', '2004-12-05');

INSERT INTO courses VALUES
(201, 'Python Full Stack', 15000),
(202, 'Java Programming', 12000),
(203, 'Web Development', 10000),
(204, 'Database Management', 8000);

INSERT INTO enrollments VALUES
(1, 101, 201, '2026-01-10', 'Completed'),
(2, 101, 203, '2026-01-15', 'Active'),
(3, 102, 201, '2026-02-01', 'Active'),
(4, 103, 202, '2026-02-05', 'Completed'),
(5, 103, 204, '2026-02-10', 'Active'),
(6, 104, 203, '2026-03-01', 'Active'),
(7, 105, 201, '2026-03-05', 'Active'),
(8, 105, 202, '2026-03-10', 'Completed');

INSERT INTO student_documents VALUES
(1, 101, 'Aadhar'),
(2, 102, 'Transfer Certificate');

INSERT INTO student_course_summary
SELECT s.student_id, s.student_name, c.course_name, d.department_name
FROM students s
JOIN departments d ON s.department_id = d.department_id
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;
