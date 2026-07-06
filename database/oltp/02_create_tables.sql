-- ============================================================
-- RetailSphere
-- OLTP Database Schema
-- PostgreSQL 17
-- ============================================================

-- Drop tables if they already exist (for easy re-running)

DROP TABLE IF EXISTS returns CASCADE;
DROP TABLE IF EXISTS reviews CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS promotions CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS warehouses CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

-- ============================================================
-- CUSTOMERS
-- ============================================================

CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    phone VARCHAR(20),
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    country VARCHAR(100) DEFAULT 'Brazil',
    registration_date DATE
);

-- ============================================================
-- CATEGORIES
-- ============================================================

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) UNIQUE NOT NULL
);

-- ============================================================
-- SUPPLIERS
-- ============================================================

CREATE TABLE suppliers (
    supplier_id VARCHAR(50) PRIMARY KEY,
    supplier_name VARCHAR(150),
    contact_email VARCHAR(255),
    country VARCHAR(100),
    rating NUMERIC(2,1)
);

-- ============================================================
-- WAREHOUSES
-- ============================================================

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(150) NOT NULL,
    city VARCHAR(100),
    state VARCHAR(100),
    capacity INTEGER CHECK(capacity >= 0)
);

-- ============================================================
-- PRODUCTS
-- ============================================================

CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,

    category_id INTEGER,
    supplier_id VARCHAR(50),

    product_name VARCHAR(255),
    brand VARCHAR(100),

    cost_price NUMERIC(10,2) CHECK(cost_price >= 0),
    selling_price NUMERIC(10,2) CHECK(selling_price >= 0),

    weight NUMERIC(10,2),

    CONSTRAINT fk_product_category
        FOREIGN KEY(category_id)
        REFERENCES categories(category_id),

    CONSTRAINT fk_product_supplier
        FOREIGN KEY(supplier_id)
        REFERENCES suppliers(supplier_id)
);

-- ============================================================
-- INVENTORY
-- ============================================================

CREATE TABLE inventory (

    inventory_id SERIAL PRIMARY KEY,

    warehouse_id INTEGER NOT NULL,

    product_id VARCHAR(50) NOT NULL,

    stock_quantity INTEGER NOT NULL CHECK(stock_quantity >= 0),

    reorder_level INTEGER DEFAULT 10,

    last_updated TIMESTAMP,

    CONSTRAINT fk_inventory_warehouse
        FOREIGN KEY(warehouse_id)
        REFERENCES warehouses(warehouse_id),

    CONSTRAINT fk_inventory_product
        FOREIGN KEY(product_id)
        REFERENCES products(product_id)
);

-- ============================================================
-- ORDERS
-- ============================================================

CREATE TABLE orders (

    order_id VARCHAR(50) PRIMARY KEY,

    customer_id VARCHAR(50) NOT NULL,

    order_date TIMESTAMP,

    status VARCHAR(50),

    total_amount NUMERIC(12,2),

    CONSTRAINT fk_order_customer
        FOREIGN KEY(customer_id)
        REFERENCES customers(customer_id)
);

-- ============================================================
-- ORDER ITEMS
-- ============================================================

CREATE TABLE order_items (

    order_item_id SERIAL PRIMARY KEY,

    order_id VARCHAR(50) NOT NULL,

    product_id VARCHAR(50) NOT NULL,

    quantity INTEGER NOT NULL CHECK(quantity > 0),

    selling_price NUMERIC(10,2),

    discount NUMERIC(10,2) DEFAULT 0,

    CONSTRAINT fk_orderitems_order
        FOREIGN KEY(order_id)
        REFERENCES orders(order_id),

    CONSTRAINT fk_orderitems_product
        FOREIGN KEY(product_id)
        REFERENCES products(product_id)
);

-- ============================================================
-- PAYMENTS
-- ============================================================

CREATE TABLE payments (

    payment_id SERIAL PRIMARY KEY,

    order_id VARCHAR(50) NOT NULL,

    payment_method VARCHAR(50),

    payment_status VARCHAR(50),

    payment_date TIMESTAMP,

    payment_amount NUMERIC(10,2),

    CONSTRAINT fk_payment_order
        FOREIGN KEY(order_id)
        REFERENCES orders(order_id)
);

-- ============================================================
-- SHIPMENTS
-- ============================================================

CREATE TABLE shipments (

    shipment_id SERIAL PRIMARY KEY,

    order_id VARCHAR(50) UNIQUE,

    warehouse_id INTEGER,

    courier VARCHAR(100),

    shipping_cost NUMERIC(10,2),

    shipped_date TIMESTAMP,

    delivered_date TIMESTAMP,

    delivery_status VARCHAR(50),

    CONSTRAINT fk_shipment_order
        FOREIGN KEY(order_id)
        REFERENCES orders(order_id),

    CONSTRAINT fk_shipment_warehouse
        FOREIGN KEY(warehouse_id)
        REFERENCES warehouses(warehouse_id)
);

-- ============================================================
-- REVIEWS
-- ============================================================

CREATE TABLE reviews (

    review_id VARCHAR(50) PRIMARY KEY,

    order_id VARCHAR(50) UNIQUE,

    customer_id VARCHAR(50),

    rating INTEGER CHECK(rating BETWEEN 1 AND 5),

    review_comment TEXT,

    review_date TIMESTAMP,

    CONSTRAINT fk_review_order
        FOREIGN KEY(order_id)
        REFERENCES orders(order_id),

    CONSTRAINT fk_review_customer
        FOREIGN KEY(customer_id)
        REFERENCES customers(customer_id)
);

-- ============================================================
-- RETURNS
-- ============================================================

CREATE TABLE returns (

    return_id SERIAL PRIMARY KEY,

    order_item_id INTEGER UNIQUE,

    return_reason VARCHAR(255),

    refund_amount NUMERIC(10,2),

    return_date TIMESTAMP,

    CONSTRAINT fk_return_orderitem
        FOREIGN KEY(order_item_id)
        REFERENCES order_items(order_item_id)
);

-- ============================================================
-- PROMOTIONS
-- ============================================================

CREATE TABLE promotions (

    promotion_id SERIAL PRIMARY KEY,

    product_id VARCHAR(50),

    discount_percentage NUMERIC(5,2),

    start_date DATE,

    end_date DATE,

    CONSTRAINT fk_promotion_product
        FOREIGN KEY(product_id)
        REFERENCES products(product_id)
);

-- ============================================================
-- EMPLOYEES
-- ============================================================

CREATE TABLE employees (

    employee_id SERIAL PRIMARY KEY,

    warehouse_id INTEGER,

    employee_name VARCHAR(150),

    designation VARCHAR(100),

    salary NUMERIC(10,2),

    CONSTRAINT fk_employee_warehouse
        FOREIGN KEY(warehouse_id)
        REFERENCES warehouses(warehouse_id)
);