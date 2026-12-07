-- Late delivery rate in Black Friday week against the rest of the period.
-- Late means the delivery timestamp is after the promised date.

SELECT
  CASE WHEN LEFT(o.order_purchase_timestamp,10) BETWEEN '2017-11-20' AND '2017-11-26' THEN 'bf_week' ELSE 'rest' END AS period,
  COUNT(*) AS delivered_orders,
  SUM(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1 ELSE 0 END) AS late_orders,
  ROUND(100 * SUM(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_late
FROM orders o
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY period;