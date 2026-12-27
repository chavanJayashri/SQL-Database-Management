-- =====================================================
-- Department and Employee Management
-- MySQL 8.0+
-- =====================================================

CREATE DATABASE IF NOT EXISTS company_management_db;
USE company_management_db;

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100) NOT NULL,
    job_title VARCHAR(100),
    salary DECIMAL(10,2),
    hire_date DATE,
    department_id INT,
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

-- Sample departments
INSERT INTO departments (department_name, location) VALUES
('Human Resources', 'Pune'),
('Information Technology', 'Nashik'),
('Finance', 'Mumbai'),
('Marketing', 'Pune');

-- Sample employees
INSERT INTO employees
(employee_name, job_title, salary, hire_date, department_id) VALUES
('Rohan Mehta', 'HR Executive', 42000.00, '2023-04-15', 1),
('Sara Khan', 'Software Developer', 65000.00, '2022-08-01', 2),
('Vedant Shah', 'Accountant', 48000.00, '2021-11-20', 3),
('Mira Nair', 'Marketing Executive', 45000.00, '2024-01-10', 4),
('Arjun Rao', 'Database Administrator', 72000.00, '2020-06-05', 2),
('Tara Singh', 'HR Assistant', 35000.00, '2024-05-18', 1);

-- 1. Display all departments
SELECT * FROM departments;

-- 2. Display all employees
SELECT * FROM employees;

-- 3. Display employees with their department names
SELECT e.employee_id, e.employee_name, e.job_title,
       d.department_name, d.location
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id;

-- 4. Find employees earning more than 45000
SELECT * FROM employees
WHERE salary > 45000
ORDER BY salary DESC;

-- 5. Count employees in each department
SELECT d.department_name, COUNT(e.employee_id) AS employee_count
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 6. Calculate average salary by department
SELECT d.department_name, ROUND(AVG(e.salary), 2) AS average_salary
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 7. Find the highest-paid employee
SELECT employee_name, job_title, salary
FROM employees
ORDER BY salary DESC
LIMIT 1;

-- 8. Find departments with an average salary above 45000
SELECT d.department_name, AVG(e.salary) AS average_salary
FROM departments AS d
JOIN employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING AVG(e.salary) > 45000;

-- 9. Update an employee's salary (example)
UPDATE employees
SET salary = 68000.00
WHERE employee_id = 2;

-- 10. Verify the update
SELECT * FROM employees WHERE employee_id = 2;
