-- =====================================================
-- FOLLOW-UP EXERCISE
-- DATABASE: college_db
-- name sagar
-- regno 26pmc147
-- =====================================================

USE college_db;


-- =====================================================
-- PART A: INSERTING ADDITIONAL DATA
-- =====================================================

-- Exercise 1: Insert additional departments

INSERT INTO department (department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D'),
('Commerce', 'Block E');


-- Check inserted departments

SELECT * FROM department;


-- Exercise 2: Insert additional students

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);


-- Check inserted students

SELECT * FROM student;


-- Exercise 3: Insert courses
-- Ensure the course table has been created.
-- Ensure department_id values match existing departments.

INSERT INTO course
(course_name, course_code, course_duration, fees, course_status, department_id)
VALUES
('BSc Computer Science', 'bcs', 3, 20000, 'Active', 1),
('BCom', 'bm', 3, 20000, 'Active', 2),
('BA English', 'bae', 3, 20000, 'Active', 1);


-- Check all inserted records

SELECT * FROM course;
SELECT * FROM department;
SELECT * FROM student;


-- =====================================================
-- PART B: MODIFYING DATA (UPDATE & DELETE)
-- =====================================================

-- Exercise 4: Update a single student record
-- Change the department of student_id 2 to department_id 2.

UPDATE student
SET department_id = 2
WHERE student_id = 2;


-- Verify updated record

SELECT * FROM student
WHERE student_id = 2;


-- Exercise 5: Increase all course fees by 10%

-- Temporarily disable safe update mode

SET SQL_SAFE_UPDATES = 0;

UPDATE course
SET fees = fees * 1.10;

-- Enable safe update mode again

SET SQL_SAFE_UPDATES = 0;


-- Verify updated course fees

SELECT * FROM course;


-- Exercise 6: Delete Amit Singh's record

DELETE FROM student
WHERE student_name = 'Amit Singh';


-- Verify deletion

SELECT * FROM student
WHERE student_name = 'Amit Singh';


-- Exercise 7: Attempt to delete Science department
-- This may fail if students or courses reference department_id = 3.
-- Foreign key constraints prevent deleting referenced departments.

DELETE FROM department
WHERE department_id = 3;


-- =====================================================
-- PART C: ALTERING TABLE STRUCTURE
-- =====================================================

-- Exercise 8: Add phone_number column to student table

ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);


-- Verify new column

DESCRIBE student;


-- Exercise 9: Modify student_name column size

ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);


-- Verify modified column

DESCRIBE student;


-- Exercise 10: Drop building column from department table

ALTER TABLE department
DROP COLUMN building;


-- Verify department table structure

DESCRIBE department;


-- =====================================================
-- PART D: QUERYING DATA
-- =====================================================

-- Exercise 11: Find students older than 20
-- Belonging to department_id 1.

SELECT *
FROM student
WHERE age > 20
AND department_id = 1;


-- Exercise 12: Find students with Gmail addresses

SELECT *
FROM student
WHERE email LIKE '%@gmail.com';


-- Exercise 13: Sort students by admission date
-- Newest admission first.

SELECT *
FROM student
ORDER BY admission_date DESC;


-- Exercise 14: Find total number of students

SELECT COUNT(*) AS total_students
FROM student;


-- Exercise 15: Find average age of students

SELECT AVG(age) AS average_age
FROM student;


-- Exercise 16: Count students in each department

SELECT
    department_id,
    COUNT(*) AS student_count
FROM student
GROUP BY department_id;


-- Exercise 17: INNER JOIN student and department tables
-- Display student name, email and department name.

SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;


-- =====================================================
-- FINAL VERIFICATION
-- =====================================================

-- Display all students

SELECT * FROM student;


-- Display all departments

SELECT * FROM department;


-- Display all courses

SELECT * FROM course;


-- =====================================================
-- END OF FOLLOW-UP EXERCISE
-- =====================================================