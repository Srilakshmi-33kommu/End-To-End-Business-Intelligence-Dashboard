-- Olist E-Commerce: SQL queries (SQLite)
-- Run these in DB Browser for SQLite after importing the 9 CSV files.


-- 1. One clean view: delivered orders joined with items, customers and products
CREATE VIEW sales_data AS
SELECT
  o.order_id,
  o.order_purchase_timestamp,
  o.order_delivered_customer_date,
  o.order_estimated_delivery_date,
  c.customer_state,
  c.customer_city,
  i.price,
  i.freight_value,
  p.product_category_name
FROM olist_orders_dataset o
JOIN olist_order_items_dataset i ON o.order_id = i.order_id
JOIN olist_customers_dataset c ON o.customer_id = c.customer_id
JOIN olist_products_dataset p ON i.product_id = p.product_id
WHERE o.order_status = 'delivered';


-- 2. Main numbers (kpi_summary.csv)
SELECT
  COUNT(DISTINCT order_id) AS total_orders,
  ROUND(SUM(price), 0) AS total_revenue,
  ROUND(AVG(julianday(order_delivered_customer_date) - julianday(order_purchase_timestamp)), 1) AS avg_delivery_days,
  ROUND(100.0 * AVG(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END), 1) AS late_percent
FROM sales_data;


-- 3. Revenue, delivery time and late percent by state (state_summary.csv)
SELECT
  customer_state,
  COUNT(DISTINCT order_id) AS orders,
  ROUND(SUM(price), 0) AS revenue,
  ROUND(AVG(julianday(order_delivered_customer_date) - julianday(order_purchase_timestamp)), 1) AS avg_days,
  ROUND(100.0 * AVG(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END), 1) AS late_percent
FROM sales_data
GROUP BY customer_state
ORDER BY revenue DESC;


-- 4. Check: how many orders per month? (used to decide where the monthly trend should start)
SELECT
  strftime('%Y-%m', order_purchase_timestamp) AS month,
  COUNT(DISTINCT order_id) AS orders
FROM sales_data
GROUP BY month
ORDER BY month;


-- 5. Monthly revenue from January 2017 (monthly_revenue.csv)
SELECT
  strftime('%Y-%m', order_purchase_timestamp) AS month,
  COUNT(DISTINCT order_id) AS orders,
  ROUND(SUM(price), 0) AS revenue
FROM sales_data
WHERE order_purchase_timestamp >= '2017-01-01'
GROUP BY month
ORDER BY month;


-- 6. Top 15 product categories, with English names (top_categories.csv)
SELECT
  t.product_category_name_english AS category,
  COUNT(DISTINCT s.order_id) AS orders,
  ROUND(SUM(s.price), 0) AS revenue
FROM sales_data s
JOIN product_category_name_translation t
  ON s.product_category_name = t.product_category_name
GROUP BY category
ORDER BY revenue DESC
LIMIT 15;
