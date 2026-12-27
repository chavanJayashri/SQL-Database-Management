-- =====================================================
-- Student Management System
-- MySQL 8.0+
-- =====================================================

CREATE DATABASE IF NOT EXISTS student_management_db;
USE student_management_db;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    age INT,
    department VARCHAR(60),
    city VARCHAR(60)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    marks DECIMAL(5,2),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Sample student records
INSERT INTO students (student_name, age, department, city) VALUES
('Aarav Patil', 19, 'Computer Science', 'Nashik'),
('Diya Sharma', 20, 'Information Technology', 'Pune'),
('Kabir Deshmukh', 18, 'Computer Science', 'Mumbai'),
('Anaya Joshi', 21, 'Electronics', 'Nashik'),
('Ishaan Kulkarni', 20, 'Information Technology', 'Pune');

-- Sample course records
INSERT INTO courses (course_name, credits) VALUES
('Database Management', 4),
('Programming Fundamentals', 3),
('Web Development', 3);

-- Sample enrollments
INSERT INTO enrollments (student_id, course_id, enrollment_date, marks) VALUES
(1, 1, '2026-07-10', 88.50),
(1, 2, '2026-07-11', 91.00),
(2, 1, '2026-07-10', 84.00),
(3, 3, '2026-07-12', 78.50),
(4, 2, '2026-07-13', 89.00),
(5, 1, '2026-07-14', 93.50);

-- 1. Display all students
SELECT * FROM students;

-- 2. Find students from Nashik
SELECT * FROM students
WHERE city = 'Nashik';

-- 3. Sort students by age
SELECT * FROM students
ORDER BY age ASC;

-- 4. Count students in each department
SELECT department, COUNT(*) AS student_count
FROM students
GROUP BY department;

-- 5. Display students, courses, and marks
SELECT s.student_name, c.course_name, e.marks
FROM enrollments AS e
INNER JOIN students AS s ON e.student_id = s.student_id
INNER JOIN courses AS c ON e.course_id = c.course_id
ORDER BY s.student_name;

-- 6. Calculate average marks for each course
SELECT c.course_name, ROUND(AVG(e.marks), 2) AS average_marks
FROM courses AS c
LEFT JOIN enrollments AS e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- 7. Find students scoring above 85
SELECT s.student_name, c.course_name, e.marks
FROM enrollments AS e
JOIN students AS s ON e.student_id = s.student_id
JOIN courses AS c ON e.course_id = c.course_id
WHERE e.marks > 85
ORDER BY e.marks DESC;

-- 8. Update a student's city (example)
UPDATE students
SET city = 'Aurangabad'
WHERE student_id = 3;

-- 9. Verify the update
SELECT * FROM students WHERE student_id = 3;
