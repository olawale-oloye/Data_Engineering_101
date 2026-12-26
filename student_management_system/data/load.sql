-- PostgreSQL seed loader for an existing empty schema matching the supplied ERD.
-- Run from psql, from the directory containing the CSV files: psql -d YOUR_DB -f load.sql
-- The CSVs contain synthetic data, not real student/staff information.
BEGIN;
\copy departments (department_id, name, building, created_at) FROM 'departments.csv' WITH (FORMAT csv, HEADER true, NULL '')
\copy instructors (instructor_id, first_name, last_name, email, phone, date_of_birth, hire_date, salary, department_id, created_at) FROM 'instructors.csv' WITH (FORMAT csv, HEADER true, NULL '')
\copy students (student_id, first_name, last_name, email, phone, date_of_birth, enrolment_date, department_id, is_active, created_at) FROM 'students.csv' WITH (FORMAT csv, HEADER true, NULL '')
\copy courses (course_id, course_code, name, description, credits, department_id, created_at) FROM 'courses.csv' WITH (FORMAT csv, HEADER true, NULL '')
\copy classes (class_id, course_id, instructor_id, semester, year, max_students, schedule, created_at) FROM 'classes.csv' WITH (FORMAT csv, HEADER true, NULL '')
\copy enrollments (enrollment_id, student_id, class_id, enrollment_date, grade, created_at) FROM 'enrollments.csv' WITH (FORMAT csv, HEADER true, NULL '')
COMMIT;
