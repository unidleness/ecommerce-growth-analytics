#统计交付订单与取消订单
SELECT
    COUNT(*) AS total_orders,
    SUM(
        CASE
            WHEN order_status = 'delivered'
            THEN 1 ELSE 0
        END
    ) AS delivered_orders,
    SUM(
        CASE
            WHEN order_status = 'canceled'
            THEN 1 ELSE 0
        END
    ) AS canceled_orders
FROM orders;

#查询商品销售额和客单价
SELECT
    COUNT(DISTINCT o.order_id) AS delivered_orders,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    ROUND(
        SUM(oi.price) /
        COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered';

#查询每月销售额变化
SELECT
    DATE_FORMAT(o.order_purchase_timestamp,'Y-%m') AS order_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY order_month
ORDER BY order_month;

#每月购买用户数量
SELECT
    DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m') AS order_month,
    COUNT(DISTINCT c.customer_unique_id)
        AS unique_customers
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY order_month
ORDER BY order_month;

#不同订单状态的对比
SELECT
    order_status,
    COUNT(*) AS order_count,
    ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM orders),2) AS percentage
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;
