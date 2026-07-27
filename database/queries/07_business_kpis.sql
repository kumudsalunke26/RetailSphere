/*
=====================================================
RetailSphere Analytics
Topic : Business KPIs
=====================================================
*/

---------------------------------------------------------
-- KPI 1 : Total Revenue
---------------------------------------------------------
SELECT
    ROUND(SUM(total_amount),2) AS total_revenue
FROM orders;

---------------------------------------------------------
-- KPI 2 : Total Orders
---------------------------------------------------------
SELECT
    COUNT(*) AS total_orders
FROM orders;

---------------------------------------------------------
-- KPI 3 : Total Customers
---------------------------------------------------------
SELECT
    COUNT(*) AS total_customers
FROM customers;

---------------------------------------------------------
-- KPI 4 : Average Order Value
---------------------------------------------------------
SELECT
    ROUND(AVG(total_amount),2) AS avg_order_value
FROM orders;

---------------------------------------------------------
-- KPI 5 : Monthly Revenue
---------------------------------------------------------
SELECT
    DATE_TRUNC('month',order_date) AS month,
    ROUND(SUM(total_amount),2) AS revenue
FROM orders
GROUP BY DATE_TRUNC('month',order_date)
ORDER BY month;

---------------------------------------------------------
-- KPI 6 : Top 10 Customers by Revenue
---------------------------------------------------------
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    ROUND(SUM(o.total_amount),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY revenue DESC
LIMIT 10;

---------------------------------------------------------
-- KPI 7 : Revenue by State
---------------------------------------------------------
SELECT
    c.state,
    ROUND(SUM(o.total_amount),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
GROUP BY c.state
ORDER BY revenue DESC;

---------------------------------------------------------
-- KPI 8 : Top 10 Selling Products
---------------------------------------------------------
SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p
ON oi.product_id=p.product_id
GROUP BY p.product_name
ORDER BY units_sold DESC
LIMIT 10;

---------------------------------------------------------
-- KPI 9 : Average Review Rating
---------------------------------------------------------
SELECT
    ROUND(AVG(rating),2) AS average_rating
FROM reviews;

---------------------------------------------------------
-- KPI 10 : Payment Method Distribution
---------------------------------------------------------
SELECT
    payment_method,
    COUNT(*) AS transactions,
    ROUND(SUM(payment_amount),2) AS revenue
FROM payments
GROUP BY payment_method
ORDER BY revenue DESC;

---------------------------------------------------------
-- KPI 11 : Delivery Status Distribution
---------------------------------------------------------
SELECT
    delivery_status,
    COUNT(*) AS total_shipments
FROM shipments
GROUP BY delivery_status
ORDER BY total_shipments DESC;

---------------------------------------------------------
-- KPI 12 : Inventory by Warehouse
---------------------------------------------------------
SELECT
    w.warehouse_name,
    SUM(i.stock_quantity) AS stock
FROM warehouses w
JOIN inventory i
ON w.warehouse_id=i.warehouse_id
GROUP BY w.warehouse_name
ORDER BY stock DESC;

---------------------------------------------------------
-- KPI 13 : Monthly Order Count
---------------------------------------------------------
SELECT
    DATE_TRUNC('month',order_date) AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY DATE_TRUNC('month',order_date)
ORDER BY month;

---------------------------------------------------------
-- KPI 14 : Category-wise Products
---------------------------------------------------------
SELECT
    c.category_name,
    COUNT(*) AS products
FROM categories c
JOIN products p
ON c.category_id=p.category_id
GROUP BY c.category_name
ORDER BY products DESC;

---------------------------------------------------------
-- KPI 15 : Average Shipping Cost
---------------------------------------------------------
SELECT
    ROUND(AVG(shipping_cost),2) AS avg_shipping_cost
FROM shipments;