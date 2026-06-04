-- Snapdeal-style marketplace schema (SQLite)
PRAGMA foreign_keys = ON;

-- ============ DIMENSIONS ============

CREATE TABLE categories (
    category_id   INTEGER PRIMARY KEY,
    category_name TEXT NOT NULL UNIQUE,
    parent_category TEXT
);

CREATE TABLE sellers (
    seller_id     INTEGER PRIMARY KEY,
    seller_name   TEXT NOT NULL,
    city          TEXT NOT NULL,
    rating        REAL CHECK (rating BETWEEN 1 AND 5),
    fulfillment_sla_days INTEGER NOT NULL DEFAULT 3
);

CREATE TABLE users (
    user_id       INTEGER PRIMARY KEY,
    full_name     TEXT NOT NULL,
    email         TEXT NOT NULL UNIQUE,
    city          TEXT NOT NULL,
    city_tier     TEXT NOT NULL CHECK (city_tier IN ('Metro', 'Tier-2', 'Tier-3')),
    signup_date   DATE NOT NULL,
    acquisition_channel TEXT NOT NULL CHECK (
        acquisition_channel IN ('Organic', 'Paid Search', 'Social', 'Referral', 'App Install')
    )
);

CREATE TABLE products (
    product_id    INTEGER PRIMARY KEY,
    seller_id     INTEGER NOT NULL REFERENCES sellers(seller_id),
    category_id   INTEGER NOT NULL REFERENCES categories(category_id),
    product_name  TEXT NOT NULL,
    list_price_inr REAL NOT NULL CHECK (list_price_inr > 0),
    inventory_qty INTEGER NOT NULL DEFAULT 0 CHECK (inventory_qty >= 0),
    is_active     INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0, 1))
);

CREATE TABLE coupons (
    coupon_id     INTEGER PRIMARY KEY,
    coupon_code   TEXT NOT NULL UNIQUE,
    discount_type TEXT NOT NULL CHECK (discount_type IN ('PERCENT', 'FLAT')),
    discount_value REAL NOT NULL,
    min_order_inr REAL NOT NULL DEFAULT 0,
    valid_from    DATE NOT NULL,
    valid_to      DATE NOT NULL
);

-- ============ BEHAVIOR / FACTS ============

CREATE TABLE sessions (
    session_id    INTEGER PRIMARY KEY,
    user_id       INTEGER REFERENCES users(user_id),
    session_date  DATE NOT NULL,
    device        TEXT NOT NULL CHECK (device IN ('Mobile', 'Web', 'App')),
    channel       TEXT NOT NULL
);

CREATE TABLE session_events (
    event_id      INTEGER PRIMARY KEY,
    session_id    INTEGER NOT NULL REFERENCES sessions(session_id),
    event_type    TEXT NOT NULL CHECK (
        event_type IN ('product_view', 'add_to_cart', 'begin_checkout', 'purchase')
    ),
    product_id    INTEGER REFERENCES products(product_id),
    event_ts      TEXT NOT NULL
);

CREATE TABLE search_logs (
    search_id     INTEGER PRIMARY KEY,
    session_id    INTEGER NOT NULL REFERENCES sessions(session_id),
    query_text    TEXT NOT NULL,
    results_count INTEGER NOT NULL,
    clicked_product_id INTEGER REFERENCES products(product_id)
);

CREATE TABLE carts (
    cart_id       INTEGER PRIMARY KEY,
    user_id       INTEGER NOT NULL REFERENCES users(user_id),
    created_at    TEXT NOT NULL,
    updated_at    TEXT NOT NULL
);

CREATE TABLE cart_items (
    cart_item_id  INTEGER PRIMARY KEY,
    cart_id       INTEGER NOT NULL REFERENCES carts(cart_id),
    product_id    INTEGER NOT NULL REFERENCES products(product_id),
    quantity      INTEGER NOT NULL CHECK (quantity > 0),
    added_at      TEXT NOT NULL
);

CREATE TABLE orders (
    order_id      INTEGER PRIMARY KEY,
    user_id       INTEGER NOT NULL REFERENCES users(user_id),
    order_date    DATE NOT NULL,
    order_status  TEXT NOT NULL CHECK (
        order_status IN ('PLACED', 'PAID', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'RETURNED')
    ),
    coupon_id     INTEGER REFERENCES coupons(coupon_id),
    device        TEXT NOT NULL,
    city_tier     TEXT NOT NULL
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id      INTEGER NOT NULL REFERENCES orders(order_id),
    product_id    INTEGER NOT NULL REFERENCES products(product_id),
    seller_id     INTEGER NOT NULL REFERENCES sellers(seller_id),
    quantity      INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_inr REAL NOT NULL CHECK (unit_price_inr > 0),
    discount_inr  REAL NOT NULL DEFAULT 0 CHECK (discount_inr >= 0)
);

CREATE TABLE payments (
    payment_id    INTEGER PRIMARY KEY,
    order_id      INTEGER NOT NULL UNIQUE REFERENCES orders(order_id),
    payment_method TEXT NOT NULL CHECK (
        payment_method IN ('UPI', 'Card', 'COD', 'Wallet', 'EMI')
    ),
    amount_inr    REAL NOT NULL,
    payment_status TEXT NOT NULL CHECK (payment_status IN ('SUCCESS', 'FAILED', 'PENDING')),
    paid_at       TEXT
);

CREATE TABLE shipments (
    shipment_id   INTEGER PRIMARY KEY,
    order_id      INTEGER NOT NULL UNIQUE REFERENCES orders(order_id),
    shipped_date  DATE,
    delivered_date DATE,
    promised_delivery_date DATE NOT NULL,
    shipment_status TEXT NOT NULL CHECK (
        shipment_status IN ('PENDING', 'IN_TRANSIT', 'DELIVERED', 'DELAYED')
    )
);

CREATE TABLE product_reviews (
    review_id     INTEGER PRIMARY KEY,
    order_item_id INTEGER NOT NULL REFERENCES order_items(order_item_id),
    rating        INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_date   DATE NOT NULL
);

-- ============ INDEXES ============

CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orders_user ON orders(user_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_sessions_date ON sessions(session_date);
CREATE INDEX idx_session_events_session ON session_events(session_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_seller ON products(seller_id);
