# SQL Database Management Project

A beginner-friendly MySQL project demonstrating database creation, table design, data insertion, retrieval, filtering, aggregate functions, and JOIN operations.

## Project Overview

This repository contains two independent SQL exercises:

1. **Student Management System** (`project.sql`) — manages students, courses, and enrollments.
2. **Department and Employee Management** (`project1.sql`) — manages departments and their employees.

## Project Files

| File | Description |
|---|---|
| `project.sql` | Student, course, and enrollment database |
| `project1.sql` | Department and employee database |

## Technologies Used

- MySQL 8.0+
- SQL (Structured Query Language)

## How to Run

1. Install MySQL Server and open MySQL Workbench or the MySQL command-line client.
2. Open `project.sql`.
3. Execute the script from top to bottom.
4. Open and execute `project1.sql` separately.

> Each script creates and selects its own database. You can run them independently.

## SQL Concepts Demonstrated

- `CREATE DATABASE` and `CREATE TABLE`
- Primary keys and foreign keys
- `INSERT`, `SELECT`, `UPDATE`, and `DELETE`
- `WHERE`, `ORDER BY`, and `LIMIT`
- `COUNT`, `AVG`, `MIN`, and `MAX`
- `GROUP BY` and `HAVING`
- `INNER JOIN` and `LEFT JOIN`

## Example Queries

```sql
-- List all students
SELECT * FROM students;

-- Count students in each department
SELECT department, COUNT(*) AS student_count
FROM students
GROUP BY department;

-- Show employees with their department names
SELECT e.employee_name, d.department_name
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id;
```

## Learning Goal

The goal is to practise writing SQL queries and understand how relational tables are connected using keys and JOIN operations.

## Author

Add your name here.
