-- =====================================================
-- RetailSphere
-- Basic SQL Queries
-- =====================================================

-- 1. Total Customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- 2. Total Orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 3. Total Products
SELECT COUNT(*) AS total_products
FROM products;

-- 4. Total Suppliers
SELECT COUNT(*) AS total_suppliers
FROM suppliers;

-- 5. Total Revenue
SELECT ROUND(SUM(total_amount),2) AS revenue
FROM orders;

-- 6. Orders by Status
SELECT
status,
COUNT(*) AS orders
FROM orders
GROUP BY status
ORDER BY orders DESC;

-- 7. Customers per State
SELECT
state,
COUNT(*) customers
FROM customers
GROUP BY state
ORDER BY customers DESC;

-- 8. Products per Category
SELECT
c.category_name,
COUNT(*) products
FROM products p
JOIN categories c
ON p.category_id=c.category_id
GROUP BY c.category_name
ORDER BY products DESC;

-- 9. Average Order Value
SELECT
ROUND(AVG(total_amount),2)
AS avg_order_value
FROM orders;

-- 10. Top 10 Expensive Products
SELECT
product_name,
selling_price
FROM products
ORDER BY selling_price DESC
LIMIT 10;