-- PM Question: Which searches lead to clicks and downstream purchases?

WITH search_outcomes AS (
    SELECT
        sl.search_id,
        sl.query_text,
        sl.results_count,
        sl.clicked_product_id,
        s.session_id,
        MAX(CASE WHEN e.event_type = 'purchase' AND e.product_id = sl.clicked_product_id THEN 1 ELSE 0 END) AS same_sku_purchased
    FROM search_logs sl
    JOIN sessions s ON s.session_id = sl.session_id
    LEFT JOIN session_events e ON e.session_id = s.session_id
    GROUP BY sl.search_id, sl.query_text, sl.results_count, sl.clicked_product_id, s.session_id
)
SELECT
    query_text,
    results_count,
    COUNT(*) AS searches,
    SUM(CASE WHEN clicked_product_id IS NOT NULL THEN 1 ELSE 0 END) AS with_click,
    SUM(same_sku_purchased) AS purchases_after_click,
    ROUND(100.0 * SUM(same_sku_purchased) / NULLIF(SUM(CASE WHEN clicked_product_id IS NOT NULL THEN 1 ELSE 0 END), 0), 1) AS click_to_purchase_pct
FROM search_outcomes
GROUP BY query_text, results_count
ORDER BY purchases_after_click DESC, searches DESC;
