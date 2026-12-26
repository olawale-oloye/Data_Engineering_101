CREATE TABLE courses (
  course_id SERIAL PRIMARY KEY,
  course_code varchar(20) UNIQUE NOT NULL,
  name varchar(100) UNIQUE NOT NULL,
  description text,
  credits int CHECK (credits >= 0 AND credits <= 6),
  department_id int REFERENCES departments(department_id) ON DELETE CASCADE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);