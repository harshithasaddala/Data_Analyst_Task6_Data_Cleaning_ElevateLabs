show databases;
create database online_sales;
use online_sales;

CREATE TABLE online_sales (
    order_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    product_id INT
);


INSERT INTO online_sales (order_id, order_date, amount, product_id)
VALUES
(101, '2024-01-05', 250.00, 1),
(102, '2024-01-12', 400.00, 2),
(103, '2024-02-03', 300.00, 1),
(104, '2024-02-15', 150.00, 3),
(105, '2024-03-09', 500.00, 2),
(106, '2024-03-22', 600.00, 3),
(107, '2024-04-01', 200.00, 1),
(108, '2024-04-13', 450.00, 2),
(109, '2024-04-25', 350.00, 4),
(110, '2024-05-05', 700.00, 2),
(111, '2024-05-15', 200.00, 3),
(112, '2024-06-02', 300.00, 1),
(113, '2024-06-18', 400.00, 3),
(114, '2024-07-08', 650.00, 2),
(115, '2024-07-22', 550.00, 4);

select * from online_sales;

#Analyze Monthly Revenue and Order Volume
SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM online_sales
WHERE order_date IS NOT NULL
GROUP BY sales_year, sales_month
ORDER BY sales_year, sales_month;

#Find Top 3 Months by Highest Revenue
SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM online_sales
GROUP BY sales_year, sales_month
ORDER BY total_revenue DESC
LIMIT 3;



