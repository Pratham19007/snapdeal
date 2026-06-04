from pathlib import Path

from .config import ANALYTICS_DIR
from .database import execute_query

# Maps API slug -> analytics SQL filename (without path)
ANALYTICS_SLUGS: dict[str, str] = {
    "daily-gmv": "01_daily_gmv_aov.sql",
    "funnel": "02_conversion_funnel.sql",
    "categories": "03_category_performance.sql",
    "sellers": "04_seller_scorecard.sql",
    "cart-abandonment": "05_cart_abandonment.sql",
    "cohorts": "06_cohort_retention.sql",
    "device-channel": "07_device_channel_mix.sql",
    "search": "08_search_to_purchase.sql",
    "stockout": "09_inventory_stockout.sql",
    "delivery-sla": "10_delivery_sla_impact.sql",
    "city-tier": "11_city_tier_penetration.sql",
    "promo-roi": "12_promo_roi.sql",
}


def _strip_comments(sql: str) -> str:
    lines = []
    for line in sql.splitlines():
        stripped = line.strip()
        if stripped.startswith("--") and not stripped.startswith("--!"):
            continue
        lines.append(line)
    return "\n".join(lines).strip()


def load_sql(filename: str) -> str:
    path = ANALYTICS_DIR / filename
    if not path.exists():
        raise FileNotFoundError(f"Query file not found: {path}")
    return _strip_comments(path.read_text(encoding="utf-8"))


def run_analytics(slug: str) -> list[dict]:
    if slug not in ANALYTICS_SLUGS:
        raise KeyError(slug)
    sql = load_sql(ANALYTICS_SLUGS[slug])
    return execute_query(sql)


def run_overview() -> dict:
    sql = """
    SELECT
        (SELECT COUNT(*) FROM users) AS total_users,
        (SELECT COUNT(*) FROM orders WHERE order_status NOT IN ('CANCELLED', 'RETURNED')) AS total_orders,
        (SELECT ROUND(SUM(oi.quantity * oi.unit_price_inr - oi.discount_inr), 0)
         FROM order_items oi
         JOIN orders o ON o.order_id = oi.order_id
         WHERE o.order_status NOT IN ('CANCELLED', 'RETURNED')) AS total_gmv_inr,
        (SELECT COUNT(*) FROM sessions) AS total_sessions,
        (SELECT COUNT(*) FROM sellers) AS total_sellers,
        (SELECT COUNT(*) FROM products WHERE is_active = 1) AS active_skus
    """
    rows = execute_query(sql)
    return rows[0] if rows else {}
