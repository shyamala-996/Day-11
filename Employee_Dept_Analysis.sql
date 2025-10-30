-- Employee and Department Analysis
CREATE DATABASE IF NOT EXISTS Emp_Info;
USE Emp_Info;
-- Create two tables: employees (columns: employee_id, employee_name, department_id, salary) 
-- and departments (columns: department_id, department_name)
CREATE TABLE employees (
						emp_id INT PRIMARY KEY,
                        emp_name VARCHAR(40),
                        dept_id INT,
                        emp_salary INT
                        );
SELECT * FROM employees;
-- Insert data
INSERT INTO employees (emp_id, emp_name, dept_id, emp_salary) VALUES
(101, 'Arun', 1, 80000),
(102, 'Balaji', 2, 67000),
(103, 'Aparna', 3, 75000),
(104, 'Shyam', 4, 50000);
SELECT * FROM employees;

USE Emp_Info;
CREATE TABLE departments (
						  dept_id INT PRIMARY KEY,
                          dept_name VARCHAR(40),
                          location VARCHAR(40)
                          );
SELECT * FROM departments;
-- Insert data
INSERT INTO departments (dept_id, dept_name, location) VALUES
(1, 'Engineering', 'Chennai'),
(2, 'Marketing', 'Madurai'),
(3, 'IT', 'Trichy'),
(4, 'HR', 'Salem');
SELECT * FROM departments;

-- Query 1: employee name and their department
SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;

INSERT INTO employees (emp_id, emp_name, dept_id, emp_salary) VALUES
(105, 'None', 2, 25000);
SELECT * FROM employees;

INSERT INTO departments (dept_id, dept_name, location) VALUES
(5, 'None', 'Chennai');
SELECT * FROM departments;

INSERT INTO departments (dept_id, dept_name, location) VALUES
(6, ' ', 'Chennai');
SELECT * FROM departments;

-- Query 2: Find all departments, and list the employees
SELECT d.dept_name, e.emp_name
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id;

-- Query 3: average salary for each department.
SELECT d.dept_name, AVG(e.emp_salary) AS avg_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;