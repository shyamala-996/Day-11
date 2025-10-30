-- Customer Segmentation using Subqueries
CREATE DATABASE IF NOT EXISTS cus_seg;
USE cus_seg;
-- Create a table orders (order_id, customer_id, order_date) 
CREATE TABLE orders (
					order_id INT PRIMARY KEY,
                    customer_id INT,
                    order_date DATE
                    );
SELECT * FROM orders;
INSERT INTO orders (order_id, customer_id, order_date) VALUES
(101, '2501', '2025-10-01'),
(102, '2502', '2025-10-03'),
(103, '2503', '2025-10-05'),
(104, '2501', '2025-10-08'),
(105, '2504', '2025-10-10'),
(106, '2505', '2025-10-15'),
(107, '2502', '2025-10-17'),
(108, '2503', '2025-10-20'),
(109, '2506', '2025-10-22'),
(110, '2504', '2025-10-25');
SELECT * FROM orders;
-- Create a table ratings (rating_id, customer_id, product_id, rating)
CREATE TABLE ratings (
					  ratings_id INT PRIMARY KEY,
                      customer_id INT,
                      product_id INT,
                      ratings INT
                      );
SELECT * FROM ratings;
INSERT INTO ratings (ratings_id, customer_id, product_id, ratings) VALUES
(1, 2501, 701, 5),
(2, 2502, 702, 4),
(3, 2503, 703, 3),
(4, 2504, 704, 5),
(5, 2505, 705, 2),
(6, 2502, 701, 4),
(7, 2503, 704, 5),
(8, 2501, 703, 3),
(9, 2506, 705, 4),
(10, 2504, 702, 5);
SELECT * FROM ratings;
INSERT INTO ratings (ratings_id, customer_id, product_id, ratings) VALUES
(15, 2601, 801, 5);
SELECT * FROM ratings;

INSERT INTO orders (order_id, customer_id, order_date) VALUES
(122, '2543', '2025-05-01');
SELECT * FROM orders;

-- the customer_ids of customers who are in the orders table but not in the ratings table
SELECT customer_id FROM orders
WHERE customer_id NOT IN (SELECT customer_id FROM ratings);

INSERT INTO orders (order_id, customer_id, order_date) 
VALUES (111, 2507, '2025-10-26');
SELECT * FROM orders;

SELECT o.customer_id
FROM orders o
LEFT JOIN ratings r ON o.customer_id = r.customer_id
WHERE r.customer_id IS NULL;