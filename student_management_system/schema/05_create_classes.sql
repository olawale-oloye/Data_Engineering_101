CREATE TABLE classes (
  class_id SERIAL PRIMARY KEY,
  course_id int NOT NULL REFERENCES courses(course_id) ON DELETE CASCADE,
  instructor_id int NOT NULL REFERENCES instructors(instructor_id) ON DELETE CASCADE,
  semester varchar(20) NOT NULL,
  year int NOT NULL,
  max_students int NOT NULL DEFAULT 30,
  schedule varchar(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_year CHECK (year >= 2000 AND year <= EXTRACT(YEAR FROM CURRENT_DATE))  
);