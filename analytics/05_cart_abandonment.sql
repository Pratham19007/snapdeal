-- PM Question: What share of carts never become orders, by category?

WITH cart_value AS (
    SELECT
        c.cart_id,
        c.user_id,
        c.updated_at,
        SUM(ci.quantity * p.list_price_inr) AS cart_value_inr,
        GROUP_CONCAT(DISTINCT cat.category_name) AS categories_in_cart
    FROM carts c
    JOIN cart_items ci ON ci.cart_id = c.cart_id
    JOIN products p ON p.product_id = ci.product_id
    JOIN categories cat ON cat.category_id = p.category_id
    GROUP BY c.cart_id, c.user_id, c.updated_at
),
converted AS (
    SELECT DISTINCT c.cart_id
    FROM carts c
    JOIN cart_items ci ON ci.cart_id = c.cart_id
    JOIN order_items oi ON oi.product_id = ci.product_id
    JOIN orders o ON o.order_id = oi.order_id AND o.user_id = c.user_id
    WHERE o.order_date >= DATE(c.created_at)
      AND o.order_status NOT IN ('CANCELLED', 'RETURNED')
)
SELECT
    cv.categories_in_cart,
    COUNT(*) AS carts,
    SUM(CASE WHEN conv.cart_id IS NULL THEN 1 ELSE 0 END) AS abandoned_carts,
    ROUND(100.0 * SUM(CASE WHEN conv.cart_id IS NULL THEN 1 ELSE 0 END) / COUNT(*), 1) AS abandonment_pct,
    ROUND(AVG(cv.cart_value_inr), 0) AS avg_cart_value_inr
FROM cart_value cv
LEFT JOIN converted conv ON conv.cart_id = cv.cart_id
GROUP BY cv.categories_in_cart
ORDER BY abandonment_pct DESC;
