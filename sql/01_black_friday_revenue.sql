-- Black Friday week (20-26 Nov 2017) as a share of all delivered revenue.
-- Revenue means the sum of every payment recorded for an order.

SELECT
  ROUND(SUM(CASE WHEN LEFT(o.order_purchase_timestamp,10) BETWEEN '2017-11-20' AND '2017-11-26' THEN p.paid ELSE 0 END),2) AS bf_week_revenue,
  ROUND(SUM(p.paid),2) AS total_revenue,
  ROUND(100 * SUM(CASE WHEN LEFT(o.order_purchase_timestamp,10) BETWEEN '2017-11-20' AND '2017-11-26' THEN p.paid ELSE 0 END) / SUM(p.paid),2) AS pct_of_total
FROM orders o
JOIN (SELECT order_id, SUM(payment_value) AS paid FROM payments GROUP BY order_id) p
  ON p.order_id = o.order_id
WHERE o.order_status = 'delivered';