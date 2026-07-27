-- =====================================================
-- RetailSphere
-- AGGREGATIONS & BUSINESS ANALYTICS
-- =====================================================

---------------------------------------------------------
-- 1. Total Revenue
---------------------------------------------------------
SELECT
    ROUND(SUM(total_amount), 2) AS total_revenue
FROM orders;

---------------------------------------------------------
-- 2. Average Order Value
---------------------------------------------------------
SELECT
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM orders;

---------------------------------------------------------
-- 3. Revenue by State
---------------------------------------------------------
SELECT
    c.state,
    ROUND(SUM(o.total_amount), 2) AS revenue
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.state
ORDER BY revenue DESC;

---------------------------------------------------------
-- 4. Orders by State
---------------------------------------------------------
SELECT
    c.state,
    COUNT(*) AS total_orders
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.state
ORDER BY total_orders DESC;

---------------------------------------------------------
-- 5. Top 10 Product Categories
---------------------------------------------------------
SELECT
    c.category_name,
    COUNT(*) AS products
FROM products p
JOIN categories c
ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY products DESC
LIMIT 10;

---------------------------------------------------------
-- 6. Average Product Price by Category
---------------------------------------------------------
SELECT
    c.category_name,
    ROUND(AVG(p.selling_price), 2) AS avg_price
FROM products p
JOIN categories c
ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY avg_price DESC;

---------------------------------------------------------
-- 7. Total Payment by Method
---------------------------------------------------------
SELECT
    payment_method,
    ROUND(SUM(payment_amount), 2) AS total_amount
FROM payments
GROUP BY payment_method
ORDER BY total_amount DESC;

---------------------------------------------------------
-- 8. Average Review Rating
---------------------------------------------------------
SELECT
    ROUND(AVG(rating), 2) AS average_rating
FROM reviews;

---------------------------------------------------------
-- 9. Orders by Status
---------------------------------------------------------
SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;

---------------------------------------------------------
-- 10. Inventory by Warehouse
---------------------------------------------------------
SELECT
    w.warehouse_name,
    SUM(i.stock_quantity) AS total_stock
FROM inventory i
JOIN warehouses w
ON i.warehouse_id = w.warehouse_id
GROUP BY w.warehouse_name
ORDER BY total_stock DESC;