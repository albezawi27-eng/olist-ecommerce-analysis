-- Average review score and the share of one and two star reviews, by period.

SELECT
  CASE WHEN LEFT(o.order_purchase_timestamp,10) BETWEEN '2017-11-20' AND '2017-11-26' THEN 'bf_week' ELSE 'rest' END AS period,
  COUNT(*) AS reviewed_orders,
  ROUND(AVG(r.review_score),3) AS avg_score,
  ROUND(100 * SUM(CASE WHEN r.review_score <= 2 THEN 1 ELSE 0 END) / COUNT(*),2) AS pct_1_or_2
FROM orders o
JOIN reviews r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY period;