-- PM Question: Do signup-month cohorts return to purchase in later months?

WITH first_purchase AS (
    SELECT
        u.user_id,
        DATE(u.signup_date, 'start of month') AS cohort_month,
        MIN(o.order_date) AS first_order_date
    FROM users u
    JOIN orders o ON o.user_id = u.user_id
    WHERE o.order_status NOT IN ('CANCELLED', 'RETURNED')
    GROUP BY u.user_id
),
activity AS (
    SELECT
        fp.user_id,
        fp.cohort_month,
        CAST(
            (strftime('%Y', o.order_date) - strftime('%Y', fp.first_order_date)) * 12
            + (strftime('%m', o.order_date) - strftime('%m', fp.first_order_date))
            AS INTEGER
        ) AS months_since_first_order
    FROM first_purchase fp
    JOIN orders o ON o.user_id = fp.user_id
    WHERE o.order_status NOT IN ('CANCELLED', 'RETURNED')
    GROUP BY fp.user_id, fp.cohort_month, months_since_first_order
)
SELECT
    cohort_month,
    months_since_first_order,
    COUNT(DISTINCT user_id) AS active_buyers,
    ROUND(
        100.0 * COUNT(DISTINCT user_id)
        / MAX(COUNT(DISTINCT user_id)) OVER (PARTITION BY cohort_month),
        1
    ) AS retention_pct_vs_month0
FROM activity
GROUP BY cohort_month, months_since_first_order
ORDER BY cohort_month, months_since_first_order;
