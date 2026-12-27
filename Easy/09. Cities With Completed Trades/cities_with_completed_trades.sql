-- 1. Filter order trade yang completed
WITH filter_trade AS (
  SELECT 
  user_id,
  order_id,
  status
FROM trades
WHERE status = 'Completed'
),

-- 2. Join table users dan trades
join_table AS (
  SELECT
    ft.user_id,
    ft.order_id,
    ft.status,
    u.city
  FROM filter_trade AS ft
  LEFT JOIN users AS u
    ON ft.user_id = u.user_id
)

-- 3. Hitung total order masing masing unique city dan ambil top 3 nya
SELECT DISTINCT
  city,
  COUNT(order_id) OVER (PARTITION BY city) AS total_orders
FROM join_table
ORDER BY total_orders DESC
LIMIT 3