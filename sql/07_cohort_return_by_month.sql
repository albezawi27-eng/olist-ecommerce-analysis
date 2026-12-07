-- For the January to July 2017 cohorts: how many placed another delivered order 1 to 12
-- months later, as a share of the cohort. This is the 0.47 falling to 0.18 line.

WITH first_m AS (
  SELECT customer_unique_id, MIN(order_month) AS cohort
  FROM customer_months
  GROUP BY customer_unique_id
),
cohort AS (
  SELECT customer_unique_id, cohort
  FROM first_m
  WHERE cohort BETWEEN '2017-01-01' AND '2017-07-01'
)
SELECT
  TIMESTAMPDIFF(MONTH, c.cohort, m.order_month) AS months_after,
  COUNT(DISTINCT m.customer_unique_id) AS returners,
  ROUND(100 * COUNT(DISTINCT m.customer_unique_id) / (SELECT COUNT(*) FROM cohort), 2) AS pct_of_cohort
FROM cohort c
JOIN customer_months m ON m.customer_unique_id = c.customer_unique_id
WHERE TIMESTAMPDIFF(MONTH, c.cohort, m.order_month) BETWEEN 1 AND 12
GROUP BY months_after
ORDER BY months_after;