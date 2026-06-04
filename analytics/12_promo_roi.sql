-- PM Question: Coupon discount cost vs orders and GMV attributed to promos

WITH promo_orders AS (
    SELECT
        c.coupon_code,
        c.discount_type,
        o.order_id,
        SUM(oi.discount_inr) AS discount_given,
        SUM(oi.quantity * oi.unit_price_inr - oi.discount_inr) AS net_gmv
    FROM orders o
    JOIN coupons c ON c.coupon_id = o.coupon_id
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.order_status NOT IN ('CANCELLED', 'RETURNED')
    GROUP BY c.coupon_code, c.discount_type, o.order_id
),
baseline AS (
    SELECT COUNT(DISTINCT o.order_id) AS orders_no_coupon,
           ROUND(SUM(oi.quantity * oi.unit_price_inr - oi.discount_inr), 0) AS gmv_no_coupon
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.coupon_id IS NULL AND o.order_status NOT IN ('CANCELLED', 'RETURNED')
)
SELECT
    po.coupon_code,
    po.discount_type,
    COUNT(DISTINCT po.order_id) AS orders_with_coupon,
    ROUND(SUM(po.discount_given), 0) AS total_discount_cost_inr,
    ROUND(SUM(po.net_gmv), 0) AS gmv_with_coupon_inr,
    ROUND(SUM(po.net_gmv) / NULLIF(SUM(po.discount_given), 0), 2) AS gmv_per_inr_discount,
    (SELECT orders_no_coupon FROM baseline) AS benchmark_orders_without_coupon
FROM promo_orders po
GROUP BY po.coupon_code, po.discount_type
ORDER BY gmv_with_coupon_inr DESC;
