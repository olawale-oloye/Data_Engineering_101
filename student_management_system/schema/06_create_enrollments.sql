CREATE TABLE enrollments (
  enrollment_id SERIAL PRIMARY KEY,
  student_id int NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
  class_id int NOT NULL REFERENCES classes(class_id) ON DELETE CASCADE,
  enrolment_date date DEFAULT CURRENT_DATE,
  grade varchar(2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT unique_enrollment UNIQUE (student_id, class_id)
);