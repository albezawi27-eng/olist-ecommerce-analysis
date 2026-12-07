SELECT
  LEFT(o.order_purchase_timestamp,7) AS month,
  COUNT(*) AS delivered_orders,
  ROUND(100 * SUM(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_late
FROM orders o
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
  AND LEFT(o.order_purchase_timestamp,7) BETWEEN '2017-01' AND '2018-08'
GROUP BY month
ORDER BY month;