-- =====================================================
-- RetailSphere
-- JOINS
-- =====================================================

---------------------------------------------------------
-- 1. Customer Orders
---------------------------------------------------------

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.order_date,
    o.total_amount
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;

---------------------------------------------------------
-- 2. Order Details
---------------------------------------------------------

SELECT
    oi.order_id,
    p.product_name,
    oi.quantity,
    oi.selling_price
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id;

---------------------------------------------------------
-- 3. Orders with Payment Details
---------------------------------------------------------

SELECT
    o.order_id,
    o.order_date,
    p.payment_method,
    p.payment_amount
FROM orders o
JOIN payments p
ON o.order_id = p.order_id;

---------------------------------------------------------
-- 4. Orders with Shipment Status
---------------------------------------------------------

SELECT
    o.order_id,
    s.delivery_status,
    s.courier,
    s.shipping_cost
FROM orders o
JOIN shipments s
ON o.order_id = s.order_id;

---------------------------------------------------------
-- 5. Product Categories
---------------------------------------------------------

SELECT
    p.product_name,
    c.category_name
FROM products p
JOIN categories c
ON p.category_id = c.category_id;

---------------------------------------------------------
-- 6. Supplier Products
---------------------------------------------------------

SELECT
    s.supplier_name,
    p.product_name
FROM suppliers s
JOIN products p
ON s.supplier_id = p.supplier_id;

---------------------------------------------------------
-- 7. Warehouse Inventory
---------------------------------------------------------

SELECT
    w.warehouse_name,
    p.product_name,
    i.stock_quantity
FROM inventory i
JOIN warehouses w
ON i.warehouse_id = w.warehouse_id
JOIN products p
ON i.product_id = p.product_id;

---------------------------------------------------------
-- 8. Customer Reviews
---------------------------------------------------------

SELECT
    c.first_name,
    c.last_name,
    r.rating,
    r.review_comment
FROM reviews r
JOIN customers c
ON r.customer_id = c.customer_id;

---------------------------------------------------------
-- 9. Complete Order Summary
---------------------------------------------------------

SELECT
    o.order_id,
    c.first_name,
    p.product_name,
    pay.payment_method,
    s.delivery_status
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
LEFT JOIN payments pay
ON o.order_id = pay.order_id
LEFT JOIN shipments s
ON o.order_id = s.order_id;

---------------------------------------------------------
-- 10. Orders with Reviews
---------------------------------------------------------

SELECT
    o.order_id,
    c.first_name,
    r.rating,
    r.review_comment
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
LEFT JOIN reviews r
ON o.order_id = r.order_id;