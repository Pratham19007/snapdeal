-- Realistic sample data: Snapdeal-style marketplace (Jan–Mar 2026)

INSERT INTO categories (category_id, category_name, parent_category) VALUES
(1, 'Mobiles & Tablets', 'Electronics'),
(2, 'Fashion - Men', 'Fashion'),
(3, 'Fashion - Women', 'Fashion'),
(4, 'Home & Kitchen', 'Home'),
(5, 'Beauty & Personal Care', 'Lifestyle'),
(6, 'Sports & Fitness', 'Lifestyle');

INSERT INTO sellers (seller_id, seller_name, city, rating, fulfillment_sla_days) VALUES
(1, 'TechBazaar India', 'Delhi', 4.6, 2),
(2, 'StyleHub Fashion', 'Mumbai', 4.2, 4),
(3, 'HomeEssentials Co', 'Bangalore', 4.4, 3),
(4, 'FitLife Sports', 'Pune', 3.9, 5),
(5, 'GlowBeauty Store', 'Hyderabad', 4.1, 3),
(6, 'BudgetDeals Seller', 'Jaipur', 3.5, 6);

INSERT INTO users (user_id, full_name, email, city, city_tier, signup_date, acquisition_channel) VALUES
(1, 'Aarav Sharma', 'aarav@email.com', 'Delhi', 'Metro', '2025-11-10', 'Organic'),
(2, 'Priya Nair', 'priya@email.com', 'Mumbai', 'Metro', '2025-12-01', 'Paid Search'),
(3, 'Rohan Mehta', 'rohan@email.com', 'Indore', 'Tier-2', '2026-01-05', 'Social'),
(4, 'Sneha Reddy', 'sneha@email.com', 'Hyderabad', 'Metro', '2026-01-12', 'App Install'),
(5, 'Vikram Singh', 'vikram@email.com', 'Lucknow', 'Tier-2', '2026-01-18', 'Referral'),
(6, 'Ananya Iyer', 'ananya@email.com', 'Chennai', 'Metro', '2026-01-22', 'Organic'),
(7, 'Karan Patel', 'karan@email.com', 'Ahmedabad', 'Tier-2', '2026-02-01', 'Paid Search'),
(8, 'Meera Joshi', 'meera@email.com', 'Nagpur', 'Tier-3', '2026-02-08', 'Social'),
(9, 'Arjun Das', 'arjun@email.com', 'Kolkata', 'Metro', '2026-02-14', 'Organic'),
(10, 'Divya Kulkarni', 'divya@email.com', 'Pune', 'Metro', '2026-02-20', 'App Install'),
(11, 'Harsh Verma', 'harsh@email.com', 'Bhopal', 'Tier-3', '2026-02-25', 'Referral'),
(12, 'Isha Gupta', 'isha@email.com', 'Jaipur', 'Tier-2', '2026-03-01', 'Paid Search'),
(13, 'Nikhil Rao', 'nikhil@email.com', 'Bangalore', 'Metro', '2026-03-05', 'Organic'),
(14, 'Pooja Malhotra', 'pooja@email.com', 'Chandigarh', 'Tier-2', '2026-03-08', 'Social'),
(15, 'Rahul Tiwari', 'rahul@email.com', 'Patna', 'Tier-3', '2026-03-10', 'App Install');

INSERT INTO products (product_id, seller_id, category_id, product_name, list_price_inr, inventory_qty, is_active) VALUES
(101, 1, 1, 'SnapX Pro Smartphone 128GB', 14999, 45, 1),
(102, 1, 1, 'SnapPad Lite Tablet 64GB', 8999, 0, 1),
(103, 1, 1, 'Wireless Earbuds Max', 2499, 120, 1),
(201, 2, 2, 'Men Cotton Casual Shirt', 799, 200, 1),
(202, 2, 2, 'Men Slim Fit Jeans', 1299, 85, 1),
(203, 2, 3, 'Women Floral Kurti', 599, 150, 1),
(204, 2, 3, 'Women Running Shoes', 1899, 12, 1),
(301, 3, 4, 'Non-Stick Cookware Set 5pc', 2199, 60, 1),
(302, 3, 4, 'LED Desk Lamp', 899, 0, 1),
(303, 3, 4, 'Storage Organizer 6 Box', 499, 300, 1),
(401, 4, 6, 'Yoga Mat Premium 6mm', 699, 90, 1),
(402, 4, 6, 'Adjustable Dumbbells 10kg', 3499, 8, 1),
(501, 5, 5, 'Vitamin C Face Serum 30ml', 449, 180, 1),
(502, 5, 5, 'Herbal Shampoo 400ml', 299, 250, 1),
(601, 6, 2, 'Budget Polo T-Shirt Pack of 3', 499, 500, 1),
(602, 6, 4, 'Microfiber Cleaning Cloth 10pc', 199, 0, 1);

INSERT INTO coupons (coupon_id, coupon_code, discount_type, discount_value, min_order_inr, valid_from, valid_to) VALUES
(1, 'SNAP100', 'FLAT', 100, 999, '2026-01-01', '2026-03-31'),
(2, 'FASHION15', 'PERCENT', 15, 500, '2026-01-01', '2026-03-31'),
(3, 'MEGA500', 'FLAT', 500, 5000, '2026-02-01', '2026-03-31'),
(4, 'APP10', 'PERCENT', 10, 0, '2026-01-01', '2026-03-31');

-- Sessions (sample across devices)
INSERT INTO sessions (session_id, user_id, session_date, device, channel) VALUES
(1001, 1, '2026-01-15', 'App', 'Organic'),
(1002, 2, '2026-01-16', 'Mobile', 'Paid Search'),
(1003, 3, '2026-01-20', 'Mobile', 'Social'),
(1004, 4, '2026-01-22', 'App', 'App Install'),
(1005, 5, '2026-01-25', 'Web', 'Referral'),
(1006, 6, '2026-02-02', 'App', 'Organic'),
(1007, 7, '2026-02-05', 'Mobile', 'Paid Search'),
(1008, 8, '2026-02-10', 'Mobile', 'Social'),
(1009, 1, '2026-02-12', 'App', 'Organic'),
(1010, 9, '2026-02-15', 'Web', 'Organic'),
(1011, 10, '2026-02-18', 'App', 'App Install'),
(1012, 3, '2026-02-22', 'Mobile', 'Social'),
(1013, 11, '2026-02-28', 'Mobile', 'Referral'),
(1014, 12, '2026-03-02', 'Web', 'Paid Search'),
(1015, 13, '2026-03-06', 'App', 'Organic'),
(1016, 2, '2026-03-08', 'Mobile', 'Paid Search'),
(1017, 4, '2026-03-10', 'App', 'App Install'),
(1018, 14, '2026-03-11', 'Mobile', 'Social'),
(1019, 5, '2026-03-12', 'Web', 'Referral'),
(1020, 6, '2026-03-13', 'App', 'Organic');

-- Funnel events
INSERT INTO session_events (event_id, session_id, event_type, product_id, event_ts) VALUES
-- Session 1001: full funnel purchase
(1, 1001, 'product_view', 101, '2026-01-15 10:00:00'),
(2, 1001, 'add_to_cart', 101, '2026-01-15 10:05:00'),
(3, 1001, 'begin_checkout', 101, '2026-01-15 10:08:00'),
(4, 1001, 'purchase', 101, '2026-01-15 10:12:00'),
-- 1002: view only
(5, 1002, 'product_view', 203, '2026-01-16 11:00:00'),
-- 1003: view + cart, no purchase
(6, 1003, 'product_view', 201, '2026-01-20 09:00:00'),
(7, 1003, 'add_to_cart', 201, '2026-01-20 09:10:00'),
(8, 1003, 'begin_checkout', 201, '2026-01-20 09:15:00'),
-- 1004: purchase fashion
(9, 1004, 'product_view', 204, '2026-01-22 14:00:00'),
(10, 1004, 'add_to_cart', 204, '2026-01-22 14:02:00'),
(11, 1004, 'begin_checkout', 204, '2026-01-22 14:05:00'),
(12, 1004, 'purchase', 204, '2026-01-22 14:10:00'),
-- 1005
(13, 1005, 'product_view', 301, '2026-01-25 16:00:00'),
(14, 1005, 'add_to_cart', 301, '2026-01-25 16:05:00'),
(15, 1005, 'purchase', 301, '2026-01-25 16:20:00'),
-- 1006
(16, 1006, 'product_view', 103, '2026-02-02 08:00:00'),
(17, 1006, 'purchase', 103, '2026-02-02 08:15:00'),
-- 1007-1020 abbreviated funnel mix
(18, 1007, 'product_view', 501, '2026-02-05 12:00:00'),
(19, 1007, 'add_to_cart', 501, '2026-02-05 12:05:00'),
(20, 1008, 'product_view', 601, '2026-02-10 13:00:00'),
(21, 1009, 'product_view', 101, '2026-02-12 10:00:00'),
(22, 1009, 'add_to_cart', 103, '2026-02-12 10:05:00'),
(23, 1009, 'purchase', 103, '2026-02-12 10:20:00'),
(24, 1010, 'product_view', 402, '2026-02-15 15:00:00'),
(25, 1010, 'add_to_cart', 402, '2026-02-15 15:10:00'),
(26, 1010, 'begin_checkout', 402, '2026-02-15 15:12:00'),
(27, 1011, 'product_view', 202, '2026-02-18 11:00:00'),
(28, 1011, 'purchase', 202, '2026-02-18 11:30:00'),
(29, 1012, 'product_view', 201, '2026-02-22 09:00:00'),
(30, 1012, 'add_to_cart', 201, '2026-02-22 09:05:00'),
(31, 1013, 'product_view', 303, '2026-02-28 17:00:00'),
(32, 1014, 'product_view', 102, '2026-03-02 10:00:00'),
(33, 1015, 'product_view', 101, '2026-03-06 14:00:00'),
(34, 1015, 'add_to_cart', 101, '2026-03-06 14:05:00'),
(35, 1015, 'begin_checkout', 101, '2026-03-06 14:08:00'),
(36, 1015, 'purchase', 101, '2026-03-06 14:15:00'),
(37, 1016, 'product_view', 203, '2026-03-08 11:00:00'),
(38, 1017, 'product_view', 501, '2026-03-10 09:00:00'),
(39, 1017, 'purchase', 501, '2026-03-10 09:20:00'),
(40, 1018, 'product_view', 601, '2026-03-11 16:00:00'),
(41, 1018, 'add_to_cart', 601, '2026-03-11 16:05:00'),
(42, 1019, 'product_view', 301, '2026-03-12 12:00:00'),
(43, 1020, 'product_view', 204, '2026-03-13 13:00:00'),
(44, 1020, 'add_to_cart', 204, '2026-03-13 13:05:00'),
(45, 1020, 'begin_checkout', 204, '2026-03-13 13:08:00');

INSERT INTO search_logs (search_id, session_id, query_text, results_count, clicked_product_id) VALUES
(1, 1001, 'smartphone 128gb', 12, 101),
(2, 1002, 'women kurti', 45, 203),
(3, 1003, 'men shirt cotton', 30, 201),
(4, 1007, 'face serum vitamin c', 8, 501),
(5, 1010, 'dumbbells home gym', 5, 402),
(6, 1014, 'tablet under 10000', 3, 102),
(7, 1015, 'snapx pro phone', 1, 101),
(8, 1018, 'polo tshirt pack', 20, 601);

-- Carts (some abandoned)
INSERT INTO carts (cart_id, user_id, created_at, updated_at) VALUES
(1, 3, '2026-01-20 09:00:00', '2026-01-20 09:15:00'),
(2, 8, '2026-02-10 13:00:00', '2026-02-10 13:00:00'),
(3, 9, '2026-02-15 15:00:00', '2026-02-15 15:12:00'),
(4, 3, '2026-02-22 09:00:00', '2026-02-22 09:05:00'),
(5, 13, '2026-03-06 14:00:00', '2026-03-06 14:15:00'),
(6, 10, '2026-03-13 13:00:00', '2026-03-13 13:08:00');

INSERT INTO cart_items (cart_item_id, cart_id, product_id, quantity, added_at) VALUES
(1, 1, 201, 2, '2026-01-20 09:10:00'),
(2, 2, 601, 1, '2026-02-10 13:00:00'),
(3, 3, 402, 1, '2026-02-15 15:10:00'),
(4, 4, 201, 1, '2026-02-22 09:05:00'),
(5, 5, 101, 1, '2026-03-06 14:05:00'),
(6, 6, 204, 1, '2026-03-13 13:05:00');

-- Orders
INSERT INTO orders (order_id, user_id, order_date, order_status, coupon_id, device, city_tier) VALUES
(5001, 1, '2026-01-15', 'DELIVERED', 1, 'App', 'Metro'),
(5002, 4, '2026-01-22', 'DELIVERED', 2, 'App', 'Metro'),
(5003, 5, '2026-01-25', 'DELIVERED', NULL, 'Web', 'Tier-2'),
(5004, 6, '2026-02-02', 'DELIVERED', 4, 'App', 'Metro'),
(5005, 1, '2026-02-12', 'DELIVERED', NULL, 'App', 'Metro'),
(5006, 10, '2026-02-18', 'DELIVERED', 2, 'App', 'Metro'),
(5007, 7, '2026-02-20', 'SHIPPED', 1, 'Mobile', 'Tier-2'),
(5008, 13, '2026-03-06', 'DELIVERED', 3, 'App', 'Metro'),
(5009, 4, '2026-03-10', 'PAID', 4, 'App', 'Metro'),
(5010, 2, '2026-03-08', 'CANCELLED', NULL, 'Mobile', 'Metro'),
(5011, 3, '2026-02-28', 'DELIVERED', NULL, 'Mobile', 'Tier-2'),
(5012, 11, '2026-03-01', 'DELIVERED', 1, 'Mobile', 'Tier-3'),
(5013, 12, '2026-03-05', 'RETURNED', 2, 'Web', 'Tier-2'),
(5014, 14, '2026-03-11', 'PLACED', NULL, 'Mobile', 'Tier-2'),
(5015, 9, '2026-02-25', 'DELIVERED', NULL, 'Web', 'Metro');

INSERT INTO order_items (order_item_id, order_id, product_id, seller_id, quantity, unit_price_inr, discount_inr) VALUES
(1, 5001, 101, 1, 1, 14999, 100),
(2, 5002, 204, 2, 1, 1899, 285),
(3, 5003, 301, 3, 1, 2199, 0),
(4, 5004, 103, 1, 2, 2499, 500),
(5, 5005, 103, 1, 1, 2499, 0),
(6, 5006, 202, 2, 1, 1299, 195),
(7, 5007, 501, 5, 3, 449, 100),
(8, 5008, 101, 1, 1, 14999, 500),
(9, 5009, 501, 5, 2, 449, 90),
(10, 5010, 203, 2, 2, 599, 0),
(11, 5011, 303, 3, 2, 499, 0),
(12, 5012, 601, 6, 3, 499, 100),
(13, 5013, 203, 2, 1, 599, 90),
(14, 5014, 601, 6, 2, 499, 0),
(15, 5015, 401, 4, 1, 699, 0),
(16, 5015, 502, 5, 2, 299, 0);

INSERT INTO payments (payment_id, order_id, payment_method, amount_inr, payment_status, paid_at) VALUES
(1, 5001, 'UPI', 14899, 'SUCCESS', '2026-01-15 10:15:00'),
(2, 5002, 'Card', 1614, 'SUCCESS', '2026-01-22 14:12:00'),
(3, 5003, 'COD', 2199, 'SUCCESS', '2026-01-25 16:25:00'),
(4, 5004, 'Wallet', 4498, 'SUCCESS', '2026-02-02 08:20:00'),
(5, 5005, 'UPI', 2499, 'SUCCESS', '2026-02-12 10:25:00'),
(6, 5006, 'UPI', 1104, 'SUCCESS', '2026-02-18 11:35:00'),
(7, 5007, 'Card', 1247, 'SUCCESS', '2026-02-20 18:00:00'),
(8, 5008, 'EMI', 14499, 'SUCCESS', '2026-03-06 14:20:00'),
(9, 5009, 'UPI', 808, 'SUCCESS', '2026-03-10 09:25:00'),
(10, 5010, 'Card', 1198, 'FAILED', NULL),
(11, 5011, 'UPI', 998, 'SUCCESS', '2026-02-28 17:10:00'),
(12, 5012, 'COD', 1397, 'SUCCESS', '2026-03-01 12:00:00'),
(13, 5013, 'Wallet', 509, 'SUCCESS', '2026-03-05 11:00:00'),
(14, 5014, 'UPI', 998, 'PENDING', NULL),
(15, 5015, 'Card', 1297, 'SUCCESS', '2026-02-25 20:00:00');

INSERT INTO shipments (shipment_id, order_id, shipped_date, delivered_date, promised_delivery_date, shipment_status) VALUES
(1, 5001, '2026-01-16', '2026-01-18', '2026-01-19', 'DELIVERED'),
(2, 5002, '2026-01-23', '2026-01-27', '2026-01-26', 'DELAYED'),
(3, 5003, '2026-01-26', '2026-01-30', '2026-01-29', 'DELIVERED'),
(4, 5004, '2026-02-03', '2026-02-05', '2026-02-06', 'DELIVERED'),
(5, 5005, '2026-02-13', '2026-02-14', '2026-02-16', 'DELIVERED'),
(6, 5006, '2026-02-19', '2026-02-22', '2026-02-22', 'DELIVERED'),
(7, 5007, '2026-02-21', NULL, '2026-02-24', 'IN_TRANSIT'),
(8, 5008, '2026-03-07', '2026-03-09', '2026-03-10', 'DELIVERED'),
(9, 5009, NULL, NULL, '2026-03-14', 'PENDING'),
(10, 5011, '2026-03-01', '2026-03-04', '2026-03-03', 'DELAYED'),
(11, 5012, '2026-03-02', '2026-03-08', '2026-03-06', 'DELAYED'),
(12, 5013, '2026-03-06', '2026-03-09', '2026-03-08', 'DELIVERED'),
(13, 5015, '2026-02-26', '2026-02-28', '2026-02-28', 'DELIVERED');

INSERT INTO product_reviews (review_id, order_item_id, rating, review_date) VALUES
(1, 1, 5, '2026-01-20'),
(2, 2, 4, '2026-01-28'),
(3, 3, 4, '2026-02-01'),
(4, 4, 5, '2026-02-08'),
(5, 6, 3, '2026-02-25'),
(6, 8, 5, '2026-03-11'),
(7, 11, 4, '2026-03-06'),
(8, 12, 2, '2026-03-10'),
(9, 15, 5, '2026-03-02'),
(10, 16, 4, '2026-03-03');
