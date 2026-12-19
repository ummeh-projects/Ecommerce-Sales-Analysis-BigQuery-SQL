-- Query 1: Top product categories by revenue and profit
SELECT 
  p.category,
  COUNT(oi.order_id) AS total_orders,
  ROUND(SUM(oi.sale_price), 2) AS total_revenue,
  ROUND(SUM(oi.sale_price - p.cost), 2) AS total_profit
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN `bigquery-public-data.thelook_ecommerce.products` AS p 
  ON oi.product_id = p.id
WHERE oi.status = 'Complete'
GROUP BY p.category
ORDER BY total_revenue DESC
LIMIT 10;

-- Query 2: Top countries by orders and customers
SELECT 
  u.country,
  COUNT(DISTINCT o.order_id) AS total_orders,
  COUNT(DISTINCT u.id) AS total_customers
FROM `bigquery-public-data.thelook_ecommerce.orders` AS o
JOIN `bigquery-public-data.thelook_ecommerce.users` AS u 
  ON o.user_id = u.id
GROUP BY u.country
ORDER BY total_orders DESC
LIMIT 10;

-- Query 3: Monthly revenue trend (2023-2024)
SELECT 
  FORMAT_TIMESTAMP('%Y-%m', created_at) AS month,
  COUNT(order_id) AS total_orders,
  ROUND(SUM(sale_price), 2) AS monthly_revenue
FROM `bigquery-public-data.thelook_ecommerce.order_items`
WHERE status = 'Complete'
  AND created_at >= '2023-01-01' 
  AND created_at < '2025-01-01'
GROUP BY month
ORDER BY month;