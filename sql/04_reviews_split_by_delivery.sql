-- The same reviews split four ways: period and on-time versus late.
-- This is the query that shows delivery timing carries the gap.

SELECT
  CASE WHEN LEFT(o.order_purchase_timestamp,10) BETWEEN '2017-11-20' AND '2017-11-26' THEN 'bf_week' ELSE 'rest' END AS period,
  CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'late' ELSE 'on_time' END AS delivery,
  COUNT(*) AS n,
  ROUND(AVG(r.review_score),3) AS avg_score
FROM orders o
JOIN reviews r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY period, delivery
ORDER BY period, delivery;