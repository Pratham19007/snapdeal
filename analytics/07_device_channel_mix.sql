-- PM Question: How is revenue split across device and acquisition channel?

SELECT
    o.device,
    u.acquisition_channel,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(SUM(oi.quantity * oi.unit_price_inr - oi.discount_inr), 0) AS gmv_inr,
    ROUND(
        100.0 * SUM(oi.quantity * oi.unit_price_inr - oi.discount_inr)
        / SUM(SUM(oi.quantity * oi.unit_price_inr - oi.discount_inr)) OVER (),
        1
    ) AS gmv_share_pct
FROM orders o
JOIN users u ON u.user_id = o.user_id
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status NOT IN ('CANCELLED', 'RETURNED')
GROUP BY o.device, u.acquisition_channel
ORDER BY gmv_inr DESC;
