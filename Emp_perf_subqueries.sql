-- Employee Performance with Subqueries
CREATE DATABASE IF NOT EXISTS emp_perf;
USE emp_perf;
-- create table Employees(Emp_ID, Emp_Name, Department, Performance_score)
CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Department VARCHAR(50),
    Performance_score DECIMAL(5,2)
);
SELECT * FROM Employees;
-- Insert data
INSERT INTO Employees (Emp_ID, Emp_Name, Department, Performance_Score) VALUES
(1, 'Alice', 'Engineering', 85.5),
(2, 'Bob', 'Marketing', 78.0),
(3, 'Aparna', 'IT', 92.0),
(4, 'Shyam', 'HR', 69.5),
(5, 'Yuvi', 'Logistics', 88.0),
(6, 'Sasi', 'Engineering', 75.0);
SELECT * FROM Employees;

-- Query: Employees Above Average
SELECT Emp_ID, Emp_Name, Department, Performance_Score FROM Employees
WHERE Performance_score > (
    SELECT AVG(Performance_score) FROM Employees
);






