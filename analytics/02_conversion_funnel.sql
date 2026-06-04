-- PM Question: Where do users drop in view -> cart -> checkout -> purchase?

WITH session_flags AS (
    SELECT
        s.session_id,
        MAX(CASE WHEN e.event_type = 'product_view' THEN 1 ELSE 0 END) AS viewed,
        MAX(CASE WHEN e.event_type = 'add_to_cart' THEN 1 ELSE 0 END) AS added_cart,
        MAX(CASE WHEN e.event_type = 'begin_checkout' THEN 1 ELSE 0 END) AS began_checkout,
        MAX(CASE WHEN e.event_type = 'purchase' THEN 1 ELSE 0 END) AS purchased
    FROM sessions s
    LEFT JOIN session_events e ON e.session_id = s.session_id
    GROUP BY s.session_id
),
totals AS (
    SELECT COUNT(*) AS total_sessions FROM session_flags
)
SELECT
    '1_product_view' AS funnel_step,
    SUM(viewed) AS sessions,
    ROUND(100.0 * SUM(viewed) / (SELECT total_sessions FROM totals), 1) AS pct_of_all_sessions,
    NULL AS step_conversion_pct
FROM session_flags
UNION ALL
SELECT
    '2_add_to_cart',
    SUM(added_cart),
    ROUND(100.0 * SUM(added_cart) / (SELECT total_sessions FROM totals), 1),
    ROUND(100.0 * SUM(added_cart) / NULLIF(SUM(viewed), 0), 1)
FROM session_flags
UNION ALL
SELECT
    '3_begin_checkout',
    SUM(began_checkout),
    ROUND(100.0 * SUM(began_checkout) / (SELECT total_sessions FROM totals), 1),
    ROUND(100.0 * SUM(began_checkout) / NULLIF(SUM(added_cart), 0), 1)
FROM session_flags
UNION ALL
SELECT
    '4_purchase',
    SUM(purchased),
    ROUND(100.0 * SUM(purchased) / (SELECT total_sessions FROM totals), 1),
    ROUND(100.0 * SUM(purchased) / NULLIF(SUM(began_checkout), 0), 1)
FROM session_flags
ORDER BY funnel_step;
