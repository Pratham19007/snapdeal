-- PM Question: How much demand hits out-of-stock SKUs (lost opportunity proxy)?

WITH demand_signals AS (
    SELECT
        p.product_id,
        p.product_name,
        c.category_name,
        p.inventory_qty,
        COUNT(DISTINCT se.session_id) AS view_sessions,
        COUNT(DISTINCT ci.cart_item_id) AS cart_adds
    FROM products p
    JOIN categories c ON c.category_id = p.category_id
    LEFT JOIN session_events se ON se.product_id = p.product_id AND se.event_type = 'product_view'
    LEFT JOIN cart_items ci ON ci.product_id = p.product_id
    GROUP BY p.product_id, p.product_name, c.category_name, p.inventory_qty
)
SELECT
    d.product_name,
    d.category_name,
    d.inventory_qty,
    d.view_sessions,
    d.cart_adds,
    CASE WHEN d.inventory_qty = 0 THEN 'OUT_OF_STOCK' ELSE 'IN_STOCK' END AS stock_status,
    CASE
        WHEN d.inventory_qty = 0 AND (d.view_sessions > 0 OR d.cart_adds > 0)
        THEN ROUND(p.list_price_inr * d.cart_adds, 0)
        ELSE 0
    END AS estimated_lost_gmv_inr
FROM demand_signals d
JOIN products p ON p.product_id = d.product_id
WHERE d.inventory_qty = 0 OR d.cart_adds > 0
ORDER BY estimated_lost_gmv_inr DESC, d.view_sessions DESC;
