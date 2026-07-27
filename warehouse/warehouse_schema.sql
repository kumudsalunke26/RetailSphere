-- =====================================================
-- RetailSphere Data Warehouse
-- Star Schema
-- PostgreSQL
-- =====================================================

DROP TABLE IF EXISTS fact_sales CASCADE;
DROP TABLE IF EXISTS dim_date CASCADE;
DROP TABLE IF EXISTS dim_customer CASCADE;
DROP TABLE IF EXISTS dim_product CASCADE;
DROP TABLE IF EXISTS dim_supplier CASCADE;
DROP TABLE IF EXISTS dim_warehouse CASCADE;

----------------------------------------------------------
-- CUSTOMER DIMENSION
----------------------------------------------------------

CREATE TABLE dim_customer(

customer_key SERIAL PRIMARY KEY,

customer_id VARCHAR(50) UNIQUE,

first_name VARCHAR(100),

last_name VARCHAR(100),

city VARCHAR(100),

state VARCHAR(100),

country VARCHAR(100)

);

----------------------------------------------------------
-- PRODUCT DIMENSION
----------------------------------------------------------

CREATE TABLE dim_product(

product_key SERIAL PRIMARY KEY,

product_id VARCHAR(50) UNIQUE,

product_name VARCHAR(255),

brand VARCHAR(100),

category_name VARCHAR(150)

);

----------------------------------------------------------
-- SUPPLIER DIMENSION
----------------------------------------------------------

CREATE TABLE dim_supplier(

supplier_key SERIAL PRIMARY KEY,

supplier_id VARCHAR(50) UNIQUE,

supplier_name VARCHAR(150),

country VARCHAR(100),

rating NUMERIC(2,1)

);

----------------------------------------------------------
-- WAREHOUSE DIMENSION
----------------------------------------------------------

CREATE TABLE dim_warehouse(

warehouse_key SERIAL PRIMARY KEY,

warehouse_id INTEGER UNIQUE,

warehouse_name VARCHAR(150),

city VARCHAR(100),

state VARCHAR(100)

);

----------------------------------------------------------
-- DATE DIMENSION
----------------------------------------------------------

CREATE TABLE dim_date(

date_key DATE PRIMARY KEY,

day INTEGER,

month INTEGER,

month_name VARCHAR(20),

quarter INTEGER,

year INTEGER,

week INTEGER

);

----------------------------------------------------------
-- FACT SALES
----------------------------------------------------------

CREATE TABLE fact_sales(

sales_key SERIAL PRIMARY KEY,

order_id VARCHAR(50),

customer_key INTEGER,

product_key INTEGER,

supplier_key INTEGER,

warehouse_key INTEGER,

date_key DATE,

quantity INTEGER,

selling_price NUMERIC(10,2),

total_amount NUMERIC(12,2),

payment_amount NUMERIC(12,2),

shipping_cost NUMERIC(10,2),

FOREIGN KEY(customer_key)
REFERENCES dim_customer(customer_key),

FOREIGN KEY(product_key)
REFERENCES dim_product(product_key),

FOREIGN KEY(supplier_key)
REFERENCES dim_supplier(supplier_key),

FOREIGN KEY(warehouse_key)
REFERENCES dim_warehouse(warehouse_key),

FOREIGN KEY(date_key)
REFERENCES dim_date(date_key)

);

SELECT table_name
FROM information_schema.tables
WHERE table_schema='public'
AND table_name LIKE 'dim_%'
OR table_name='fact_sales';