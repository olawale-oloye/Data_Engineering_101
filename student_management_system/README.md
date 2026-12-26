# Student Management Database System 

A PostgreSQL database for managing students, courses, instructors, and enrollments.

## Database Tables

| Table | Description |
| --- | --- |
| `departments` | Stores each academic department's name and building. Students, instructors, and courses each belong to a department. |
| `students` | Records each student's personal and contact details, department, enrolment date, and active status. |
| `instructors` | Records each instructor's personal and contact details, department, hire date, and salary. |
| `courses` | Describes each course in the catalogue, including its code, name, description, credits, and department. |
| `classes` | Represents one offering of a course in a given semester and year, with an assigned instructor, schedule, and student capacity. |
| `enrollments` | Links a student to a class and records the date they joined that class and their grade, if available. |

## How to Run

Start in the `student_management_system` directory in Bash with PostgreSQL running and `psql` available. Whenever prompted, enter the password for the PostgreSQL user `postgres` and press Enter.

### 1. Create the database

```bash
psql -U postgres -d postgres -c "CREATE DATABASE student_management;"
```

### 2. Create the tables

Run the schema files in numerical order (`01` through `06`) so referenced tables exist before dependent tables.

```bash
for file in schema/0[1-6]_*.sql; do
  psql -U postgres -d student_management -v ON_ERROR_STOP=1 -f "$file" || break
done
```

### 3. Load the sample data

Once all six scripts succeed, run the loader from the `data` directory so it can find the CSV files.

```bash
cd data
psql -U postgres -d student_management -f load.sql
```
