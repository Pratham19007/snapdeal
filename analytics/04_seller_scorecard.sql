-- PM Question: Which sellers need intervention (late delivery, low ratings)?

WITH seller_orders AS (
    SELECT
        s.seller_id,
        s.seller_name,
        s.rating AS seller_rating,
        o.order_id,
        sh.shipment_status,
        CASE
            WHEN sh.delivered_date IS NOT NULL AND sh.delivered_date > sh.promised_delivery_date
            THEN 1 ELSE 0
        END AS is_late
    FROM sellers s
    JOIN order_items oi ON oi.seller_id = s.seller_id
    JOIN orders o ON o.order_id = oi.order_id
    LEFT JOIN shipments sh ON sh.order_id = o.order_id
    WHERE o.order_status IN ('DELIVERED', 'SHIPPED', 'RETURNED')
)
SELECT
    seller_name,
    seller_rating,
    COUNT(DISTINCT order_id) AS orders_fulfilled,
    SUM(is_late) AS late_deliveries,
    ROUND(100.0 * SUM(is_late) / NULLIF(COUNT(DISTINCT order_id), 0), 1) AS late_delivery_pct,
    CASE
        WHEN seller_rating < 4.0 OR SUM(is_late) * 1.0 / NULLIF(COUNT(DISTINCT order_id), 0) > 0.3
        THEN 'WATCHLIST'
        ELSE 'HEALTHY'
    END AS pm_action_bucket
FROM seller_orders
GROUP BY seller_id, seller_name, seller_rating
ORDER BY late_delivery_pct DESC, seller_rating ASC;
