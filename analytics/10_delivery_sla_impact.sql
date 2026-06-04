-- PM Question: Do late deliveries correlate with fewer repeat purchases?

WITH user_delivery AS (
    SELECT
        o.user_id,
        MAX(CASE
            WHEN sh.delivered_date > sh.promised_delivery_date THEN 1
            ELSE 0
        END) AS had_late_delivery,
        COUNT(DISTINCT o.order_id) AS delivered_orders
    FROM orders o
    JOIN shipments sh ON sh.order_id = o.order_id
    WHERE o.order_status = 'DELIVERED'
    GROUP BY o.user_id
),
repeat_buyers AS (
    SELECT
        user_id,
        COUNT(DISTINCT order_id) AS total_orders
    FROM orders
    WHERE order_status NOT IN ('CANCELLED', 'RETURNED')
    GROUP BY user_id
)
SELECT
    CASE WHEN ud.had_late_delivery = 1 THEN 'Experienced_Late_Delivery' ELSE 'On_Time_Experience' END AS delivery_experience,
    COUNT(DISTINCT ud.user_id) AS users,
    ROUND(AVG(rb.total_orders), 2) AS avg_lifetime_orders,
    SUM(CASE WHEN rb.total_orders >= 2 THEN 1 ELSE 0 END) AS repeat_buyers,
    ROUND(100.0 * SUM(CASE WHEN rb.total_orders >= 2 THEN 1 ELSE 0 END) / COUNT(DISTINCT ud.user_id), 1) AS repeat_rate_pct
FROM user_delivery ud
JOIN repeat_buyers rb ON rb.user_id = ud.user_id
GROUP BY CASE WHEN ud.had_late_delivery = 1 THEN 'Experienced_Late_Delivery' ELSE 'On_Time_Experience' END;
