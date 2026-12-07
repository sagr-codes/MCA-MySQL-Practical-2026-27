/*
--------------------------------------------------
File              : 05_constraint_testing.sql
Purpose           : Test table constraints
Database          : college_db
--------------------------------------------------

Constraints tested:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. CHECK
6. DEFAULT
7. FOREIGN KEY
--------------------------------------------------
*/

-- Test DEFAULT constraint
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Anu', 'anu@example.com', 21, '2026-06-02', 1);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Test Student', 'amrutha@example.com', 20, '2026-06-03', 1);

-- Test CHECK constraint
-- This should produce an error because age must be 18 or above.
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Young Student', 'young@example.com', 17, '2026-06-04', 1);

-- Test FOREIGN KEY constraint
-- This should produce an error if department_id 999 does not exist.
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Foreign Key Test', 'foreign@example.com', 20, '2026-06-05', 999);