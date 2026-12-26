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

