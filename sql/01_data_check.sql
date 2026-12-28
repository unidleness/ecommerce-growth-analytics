USE ecommerce_project;

-- 查看所有数据表
SHOW TABLES;

-- 检查各数据表记录数量
SELECT COUNT(*) AS total_orders
FROM orders;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_items
FROM order_items;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_payments
FROM order_payments;

SELECT COUNT(*) AS total_reviews
FROM order_reviews;
