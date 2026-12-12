-- FreshCart Project 1 SQL Analysis Script
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
  product_id VARCHAR(10) PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  category VARCHAR(50) NOT NULL,
  cost_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
  order_id VARCHAR(12) PRIMARY KEY,
  order_date DATE NOT NULL,
  customer_id VARCHAR(10) NOT NULL,
  customer_name VARCHAR(100) NOT NULL,
  city VARCHAR(30) NOT NULL,
  category VARCHAR(50) NOT NULL,
  product_name VARCHAR(100) NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  discount_pct DECIMAL(5,2) NOT NULL DEFAULT 0,
  payment_mode VARCHAR(10) NOT NULL,
  delivery_status VARCHAR(12) NOT NULL
);

-- Q1: Total orders by delivery_status
SELECT delivery_status, COUNT(*) AS total_orders
FROM orders
GROUP BY delivery_status
ORDER BY total_orders DESC;

-- Q2: Monthly delivered revenue and profit
SELECT
    SUBSTR(order_date, 1, 7) AS month,
    ROUND(SUM(CASE WHEN delivery_status = 'Delivered'
        THEN quantity * unit_price * (1 - discount_pct / 100.0) ELSE 0 END), 2) AS delivered_revenue,
    ROUND(SUM(CASE WHEN delivery_status = 'Delivered'
        THEN (quantity * unit_price * (1 - discount_pct / 100.0)) - (quantity * cost_price) ELSE 0 END), 2) AS delivered_profit
FROM orders o
LEFT JOIN products p ON o.product_name = p.product_name
GROUP BY SUBSTR(order_date, 1, 7)
ORDER BY month;

-- Q3: Revenue and profit by category
SELECT
    o.category,
    ROUND(SUM(CASE WHEN o.delivery_status = 'Delivered'
        THEN o.quantity * o.unit_price * (1 - o.discount_pct / 100.0) ELSE 0 END), 2) AS delivered_revenue,
    ROUND(SUM(CASE WHEN o.delivery_status = 'Delivered'
        THEN (o.quantity * o.unit_price * (1 - o.discount_pct / 100.0)) - (o.quantity * p.cost_price) ELSE 0 END), 2) AS delivered_profit
FROM orders o
LEFT JOIN products p ON o.product_name = p.product_name
GROUP BY o.category
ORDER BY delivered_revenue DESC;

-- Q4: Cancellation rate by city
SELECT
    city,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN delivery_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    ROUND(100.0 * SUM(CASE WHEN delivery_status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancellation_rate_pct
FROM orders
GROUP BY city
ORDER BY cancellation_rate_pct DESC;

-- Q5: Top 10 products by delivered revenue
SELECT
    o.product_name,
    ROUND(SUM(CASE WHEN o.delivery_status = 'Delivered'
        THEN o.quantity * o.unit_price * (1 - o.discount_pct / 100.0) ELSE 0 END), 2) AS delivered_revenue
FROM orders o
LEFT JOIN products p ON o.product_name = p.product_name
GROUP BY o.product_name
ORDER BY delivered_revenue DESC
LIMIT 10;

-- Q6: Payment-mode distribution
SELECT
    payment_mode,
    COUNT(*) AS total_orders,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM orders), 2) AS order_share_pct
FROM orders
GROUP BY payment_mode
ORDER BY total_orders DESC;