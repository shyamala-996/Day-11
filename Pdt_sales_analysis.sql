-- Product-Sales Analysis
CREATE DATABASE IF NOT EXISTS sales_pdt;
USE sales_pdt;
-- create table Products(Pd_id, Pd_name, category)
CREATE TABLE Products (
    Pd_id INT PRIMARY KEY,
    Pd_name VARCHAR(50),
    category VARCHAR(50)
);
SELECT * FROM Products;

INSERT INTO Products (Pd_id, Pd_name, category) VALUES
(101, 'Rice', 'Groceries'),
(102, 'Wheat Flour', 'Groceries'),
(103, 'Oil', 'Groceries'),
(104, 'Notebook', 'Stationery'),
(105, 'Pen', 'Stationery');
SELECT * FROM Products;

-- create table sales(sales_id, Pd_id, quantity, price_per_unit
CREATE TABLE sales (
    sales_id INT PRIMARY KEY,
    Pd_id INT,
    quantity INT,
    price_per_unit DECIMAL(10,2)
);
SELECT * FROM sales;

INSERT INTO sales (sales_id, Pd_id, quantity, price_per_unit) VALUES
(1, 101, 5, 50),   
(2, 102, 3, 30),   
(3, 103, 2, 120),  
(4, 104, 10, 20),  
(5, 105, 15, 10);
SELECT * FROM sales;

-- Query: Total Sales Revenue per category
SELECT p.category, SUM(s.quantity * s.price_per_unit) AS Total_Revenue
FROM sales s
JOIN Products p ON s.Pd_id = p.Pd_id
GROUP BY p.category;


