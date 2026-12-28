USE ecommerce_project;

-- 1. 统计订单总量
SELECT COUNT(*) AS total_orders
FROM orders;

-- 2. 统计已交付订单数量
SELECT COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'delivered';

-- 3. 统计不同订单状态的订单数量
SELECT
    order_status,
    COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

-- 4. 统计商品销售总额
SELECT SUM(price) AS total_sales
FROM order_items;

-- 5. 计算商品平均价格
SELECT AVG(price) AS average_price
FROM order_items;

-- 6. 找出价格最高的10条商品订单明细
SELECT
    order_id,
    product_id,
    price
FROM order_items
ORDER BY price DESC
LIMIT 10;
