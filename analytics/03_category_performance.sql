-- PM Question: Which categories drive GMV and order volume?

SELECT
    c.category_name,
    COUNT(DISTINCT o.order_id) AS orders,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price_inr - oi.discount_inr), 0) AS gmv_inr,
    ROUND(
        100.0 * SUM(oi.quantity * oi.unit_price_inr - oi.discount_inr)
        / SUM(SUM(oi.quantity * oi.unit_price_inr - oi.discount_inr)) OVER (),
        1
    ) AS gmv_share_pct,
    ROUND(AVG(oi.unit_price_inr - oi.discount_inr / NULLIF(oi.quantity, 0)), 0) AS avg_line_value_inr
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN products p ON p.product_id = oi.product_id
JOIN categories c ON c.category_id = p.category_id
WHERE o.order_status NOT IN ('CANCELLED', 'RETURNED')
GROUP BY c.category_id, c.category_name
ORDER BY gmv_inr DESC;
