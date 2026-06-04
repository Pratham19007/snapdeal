-- PM Question: How are orders and GMV distributed across city tiers?

SELECT
    u.city_tier,
    COUNT(DISTINCT u.user_id) AS registered_users,
    COUNT(DISTINCT o.user_id) AS buyers,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(SUM(oi.quantity * oi.unit_price_inr - oi.discount_inr), 0) AS gmv_inr,
    ROUND(
        100.0 * COUNT(DISTINCT o.user_id) / NULLIF(COUNT(DISTINCT u.user_id), 0),
        1
    ) AS buyer_penetration_pct,
    ROUND(SUM(oi.quantity * oi.unit_price_inr - oi.discount_inr) * 1.0 / NULLIF(COUNT(DISTINCT o.order_id), 0), 0) AS aov_inr
FROM users u
LEFT JOIN orders o ON o.user_id = u.user_id AND o.order_status NOT IN ('CANCELLED', 'RETURNED')
LEFT JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY u.city_tier
ORDER BY gmv_inr DESC;
