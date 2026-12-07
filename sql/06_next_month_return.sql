-- Of customers acquired in January 2017 to July 2018: how many placed another delivered
-- order in the next calendar month, and the largest share that returned in any single
-- later month. This is the 0.48% and the 1.97% in the write-up.

WITH first_m AS (
  SELECT customer_unique_id, MIN(order_month) AS cohort
  FROM customer_months
  GROUP BY customer_unique_id
),
cohort AS (
  SELECT customer_unique_id, cohort
  FROM first_m
  WHERE cohort BETWEEN '2017-01-01' AND '2018-07-01'
),
later AS (
  SELECT c.customer_unique_id,
         TIMESTAMPDIFF(MONTH, c.cohort, m.order_month) AS months_after
  FROM cohort c
  JOIN customer_months m ON m.customer_unique_id = c.customer_unique_id
  WHERE TIMESTAMPDIFF(MONTH, c.cohort, m.order_month) >= 1
),
per_month AS (
  SELECT months_after, COUNT(DISTINCT customer_unique_id) AS returners
  FROM later
  GROUP BY months_after
)
SELECT
  (SELECT COUNT(*) FROM cohort) AS customers,
  (SELECT returners FROM per_month WHERE months_after = 1) AS returned_next_month,
  ROUND(100 * (SELECT returners FROM per_month WHERE months_after = 1) / (SELECT COUNT(*) FROM cohort), 2) AS pct_next_month,
  ROUND(100 * (SELECT MAX(returners) FROM per_month) / (SELECT COUNT(*) FROM cohort), 2) AS max_pct_any_later_month;