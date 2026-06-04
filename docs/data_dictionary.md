# Data Dictionary — Snapdeal Marketplace

## Core entities

### `users`
| Column | Description |
|--------|-------------|
| `user_id` | Primary key |
| `city_tier` | Metro / Tier-2 / Tier-3 — Bharat penetration metric |
| `signup_date` | Cohort anchor for retention |
| `acquisition_channel` | Organic, Paid Search, Social, Referral, App Install |

### `sellers`
Marketplace sellers with `rating` (1–5) and `fulfillment_sla_days` (promised ship window).

### `products` / `categories`
SKU catalog with `list_price_inr`, `inventory_qty`, `is_active`. Categories are parent-grouped (e.g. Fashion under lifestyle).

### `orders` / `order_items`
- **GMV (net line):** `quantity * unit_price_inr - discount_inr`
- **Statuses:** PLACED → PAID → SHIPPED → DELIVERED (or CANCELLED / RETURNED)

### `sessions` / `session_events`
Funnel instrumentation: `product_view` → `add_to_cart` → `begin_checkout` → `purchase`.

### `carts` / `cart_items`
Persistent carts for abandonment analysis (not every session has a cart row).

### `payments`
`payment_status = SUCCESS` used to filter revenue-quality orders in GMV queries.

### `shipments`
`promised_delivery_date` vs `delivered_date` drives late-delivery and repeat-rate analysis.

### `coupons`
`PERCENT` or `FLAT` discounts; applied at order level, discount stored on line items.

### `search_logs`
Query text, result count, optional `clicked_product_id` for search monetization.

---

## Key PM metrics (definitions used in queries)

| Metric | Definition in this project |
|--------|----------------------------|
| **GMV** | Sum of net line item value on non-cancelled/returned orders with successful payment (where noted) |
| **AOV** | GMV ÷ order count for a time slice |
| **Conversion** | Session-level funnel step counts ÷ prior step |
| **Retention** | % of cohort active in month N vs month 0 after first purchase |
| **Abandonment** | Carts with no matching user+SKU order after cart creation date |
| **Promo ROI** | `gmv_with_coupon / total_discount_cost` (higher = more efficient promo) |
