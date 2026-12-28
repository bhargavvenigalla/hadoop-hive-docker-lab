-- Run these inside Beeline after the Hive container is ready.
CREATE DATABASE IF NOT EXISTS portfolio_lab;
USE portfolio_lab;
CREATE TABLE IF NOT EXISTS orders (
  order_id INT,
  region STRING,
  amount DOUBLE
);
INSERT INTO orders VALUES (1, 'Munich', 120.0), (2, 'Berlin', 90.0), (3, 'Munich', 180.0);
SELECT region, COUNT(*) AS order_count, SUM(amount) AS total_amount
FROM orders
GROUP BY region
ORDER BY total_amount DESC;
