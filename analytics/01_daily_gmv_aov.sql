-- PM Question: How are GMV and AOV trending by day?
-- GMV = paid/delivered order line revenue; AOV = GMV / distinct orders

WITH daily_orders AS (
    SELECT
        o.order_date,
        o.order_id,
        SUM(oi.quantity * oi.unit_price_inr - oi.discount_inr) AS order_gmv
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.order_status NOT IN ('CANCELLED', 'RETURNED', 'PLACED')
      AND EXISTS (
          SELECT 1 FROM payments p
          WHERE p.order_id = o.order_id AND p.payment_status = 'SUCCESS'
      )
    GROUP BY o.order_date, o.order_id
)
SELECT
    order_date,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(order_gmv), 0) AS gmv_inr,
    ROUND(SUM(order_gmv) * 1.0 / COUNT(DISTINCT order_id), 0) AS aov_inr
FROM daily_orders
GROUP BY order_date
ORDER BY order_date;
