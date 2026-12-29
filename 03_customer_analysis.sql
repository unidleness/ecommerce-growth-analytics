--统计每个城市的已交付订单数量，按照数量降序排列。
SELECT 
c.customer_city,
COUNT(o.order_id) AS total_num
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
WHERE o.order_status='delivered'
GROUP BY c.customer_city
ORDER BY total_num DESC;

--统计每个真实用户的已交付订单数量，只显示购买次数大于等于 2 的用户。
SELECT 
c.customer_unique_id,
COUNT(o.order_id) AS purchase_num
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
WHERE order_status='delivered'
GROUP BY c.customer_unique_id
HAVING purchase_num>=2

--统计已交付订单中，购买过两次及以上的用户数量。
SELECT 
COUNT(*) AS repeat_customers
FROM
(SELECT 
c.customer_unique_id,
COUNT(o.order_id) AS purchase_num
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
WHERE order_status='delivered'
GROUP BY c.customer_unique_id
HAVING purchase_num>=2) AS user_purchase

--计算每个真实用户的商品消费金额，并展示消费金额最高的 10 个用户。
WITH user_rfm AS(
    SELECT
        c.customer_unique_id,
        DATEDIFF('2018-10-18',MAX(o.order_purchase_timestamp)) AS R,
        COUNT(DISTINCT o.order_id) AS F,
        SUM(oi.price) AS M
	FROM customers c
    JOIN orders o
      ON c.customer_id=o.customer_id
	JOIN order_itemS AS oi
      ON o.order_id=oi.order_id
	WHERE o.order_status='delivered'
    GROUP BY c.customer_unique_id
) 
SELECT *
FROM user_rfm
ORDER BY M DESC
LIMIT 10;

--召出最近一次购买距离分析基准日最久的 10 个用户。
WITH user_rfm AS(
    SELECT
        c.customer_unique_id,
        DATEDIFF('2018-10-18',MAX(o.order_purchase_timestamp)) AS R,
        COUNT(DISTINCT o.order_id) AS F,
        SUM(oi.price) AS M
	FROM customers c
    JOIN orders o
      ON c.customer_id=o.customer_id
	JOIN order_itemS AS oi
      ON o.order_id=oi.order_id
	WHERE o.order_status='delivered'
    GROUP BY c.customer_unique_id
) 
SELECT *
FROM user_rfm
ORDER BY F DESC
LIMIT 10;
