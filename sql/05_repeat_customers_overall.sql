-- How many customers ever bought more than once, in any month.
-- This counts distinct orders per customer, so it includes repeat orders inside the same month,
-- which is why it reads higher than the next-month return rate below.

SELECT
  COUNT(*) AS customers,
  SUM(orders > 1) AS repeat_customers,
  ROUND(100 * AVG(orders > 1), 2) AS pct_repeat
FROM (
  SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS orders
  FROM olist.orders o
  JOIN olist.customers c ON c.customer_id = o.customer_id
  WHERE o.order_status = 'delivered'
  GROUP BY c.customer_unique_id
) t;