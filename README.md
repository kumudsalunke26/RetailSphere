# RetailSphere

## End-to-End E-Commerce Data Warehouse & Analytics Platform

RetailSphere is an end-to-end e-commerce data engineering and analytics platform designed to transform raw transactional data into actionable business insights.

The project implements a complete data pipeline that:

- Extracts raw e-commerce data from CSV files
- Cleans and transforms data using Python
- Performs data quality validation
- Loads transformed data into PostgreSQL
- Implements an operational relational database
- Builds a dimensional star schema for analytical workloads
- Creates a centralized sales fact table
- Connects the analytical warehouse to Power BI
- Provides interactive dashboards for sales, customers, products, suppliers, inventory, and logistics analysis

---

## Project Overview

RetailSphere simulates a real-world e-commerce data platform.

The project uses the Brazilian E-Commerce Public Dataset by Olist as the primary source dataset. The raw data contains information about customers, orders, products, sellers, payments, reviews, geolocation, and product categories.

The data is processed through a structured Python ETL pipeline:

```text
Extract
   ↓
Transform
   ↓
Synthetic Data Generation
   ↓
Validate
   ↓
Load into PostgreSQL
   ↓
Build Star Schema
   ↓
Load Fact Table
   ↓
Power BI Analytics
```

The final platform provides an analytical foundation for exploring business performance across sales, customers, products, suppliers, inventory, warehouses, and logistics.

---

## Business Problem

E-commerce businesses generate large volumes of transactional data across multiple operational systems.

However, raw transactional data is often:

- Distributed across multiple files and tables
- Difficult to analyze directly
- Inconsistent in structure
- Not optimized for analytical workloads
- Difficult to use for business reporting
- Prone to duplicate or incomplete records

RetailSphere addresses this problem by creating a complete data engineering and analytics platform that transforms raw e-commerce data into a centralized analytical system.

The platform enables analysis of:

- Revenue and sales performance
- Customer purchasing behavior
- Product performance
- Supplier performance
- Warehouse operations
- Shipping costs
- Inventory levels
- Monthly revenue trends
- Regional sales performance

---

## System Architecture

RetailSphere follows a layered data engineering and analytics architecture.

```text
┌──────────────────────────────┐
│       Raw CSV Files          │
│   Brazilian E-Commerce Data  │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│       Extract Layer          │
│         extract.py           │
│                              │
│     Load Raw Source Data     │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│     Transformation Layer     │
│         transform.py         │
│                              │
│    Clean and Transform Data  │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│   Synthetic Data Generation  │
│         synthetic.py         │
│                              │
│ Warehouses, Inventory, etc.  │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│      Validation Layer        │
│          validate.py         │
│                              │
│  Null and Duplicate Checks   │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│          Load Layer           │
│            load.py            │
│                              │
│       Load into PostgreSQL   │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│       PostgreSQL OLTP        │
│          Database             │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│       Analytical Layer       │
│        Star Schema           │
│                              │
│ Dimensions + Fact Table      │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│          Power BI            │
│    Interactive Dashboards    │
└──────────────────────────────┘
```

---
## Technology Stack

### Programming and Data Processing

- Python 3.11+
- Pandas
- NumPy
- Faker
- SQLAlchemy

### Database

- PostgreSQL
- SQL
- pgAdmin 4

### Data Visualization

- Microsoft Power BI
- DAX

### Development Tools

- Visual Studio Code
- Git
- GitHub
- Python Virtual Environment (`.venv`)

### Documentation and Modeling

- Draw.io
- HTML Data Profiling Reports

## Dataset

The project uses the Brazilian E-Commerce Public Dataset by Olist as the primary source dataset.

The source data contains information related to:

- Customers
- Orders
- Order Items
- Payments
- Products
- Sellers
- Reviews
- Geolocation
- Product Categories

### Source Data Volume

| Dataset | Records |
|---|---:|
| Customers | 99,441 |
| Orders | 99,441 |
| Order Items | 112,650 |
| Payments | 103,886 |
| Products | 32,951 |
| Sellers | 3,095 |
| Reviews | 100,000 |
| Geolocation | 1,000,163 |

The raw data was processed through a Python-based ETL pipeline before being loaded into PostgreSQL.

---

# ETL Pipeline

RetailSphere implements a Python-based ETL pipeline to extract, transform, validate, and load e-commerce data into PostgreSQL.

The complete pipeline is orchestrated through:

```text
etl/main.py
```

### ETL Workflow

```text
Extract
   ↓
Transform
   ↓
Generate Synthetic Data
   ↓
Validate
   ↓
Load
```

### ETL Execution

From the project root:

```powershell
cd etl
python main.py
```

The pipeline performs the following steps:

### 1. Extract

The extraction layer loads raw CSV datasets into Pandas DataFrames.

Example datasets include:

- Customers
- Orders
- Order Items
- Payments
- Products
- Sellers
- Reviews
- Geolocation
- Category Translation

### 2. Transform

The transformation layer:

- Renames columns
- Creates business-friendly fields
- Generates synthetic customer information
- Maps product categories
- Assigns suppliers to products
- Calculates order totals from payment data
- Creates standardized order-item records
- Adds additional business attributes

### 3. Generate Synthetic Data

Additional operational datasets are generated to simulate a more complete e-commerce platform.

These include:

- Warehouses
- Employees
- Inventory
- Promotions
- Shipments
- Returns

### 4. Validate

The validation layer checks:

- Row counts
- Column counts
- Null values
- Duplicate records
- Data consistency

### 5. Load

The final transformed datasets are loaded into PostgreSQL in dependency order.

Parent tables are loaded before dependent tables to maintain database integrity.

---

# Database Design

RetailSphere uses PostgreSQL as the central database platform.

The project contains two major database layers:

1. Operational Database (OLTP)
2. Analytical Data Warehouse (Star Schema)

---

## Operational Database (OLTP)

The operational layer stores transformed e-commerce data in relational tables.

The main operational tables include:

```text
customers
orders
order_items
payments
products
categories
suppliers
warehouses
employees
inventory
shipments
promotions
returns
```

The operational database is designed to store detailed transactional and business data.

---

## Analytical Data Warehouse

The analytical layer uses a dimensional star schema designed for reporting and business intelligence workloads.

The star schema consists of:

### Dimension Tables

```text
dim_customer
dim_product
dim_supplier
dim_warehouse
dim_date
```

### Fact Table

```text
fact_sales
```

### Star Schema Relationships

```text
dim_customer
      │
      │ 1
      │
      │ *
fact_sales
      │
      │ *
      │
dim_product


dim_supplier
      │
      │ 1
      │
      │ *
fact_sales


dim_warehouse
      │
      │ 1
      │
      │ *
fact_sales


dim_date
      │
      │ 1
      │
      │ *
fact_sales
```

The analytical relationships are:

```text
dim_customer  1 ───────── *  fact_sales

dim_product   1 ───────── *  fact_sales

dim_supplier  1 ───────── *  fact_sales

dim_warehouse 1 ───────── *  fact_sales

dim_date      1 ───────── *  fact_sales
```

---

# Dimension Tables

The dimension tables provide descriptive context for sales analysis.

### `dim_customer`

Contains customer-level attributes such as:

- Customer key
- Customer ID
- Name
- City
- State
- Country

### `dim_product`

Contains product-level attributes such as:

- Product key
- Product ID
- Product name
- Brand
- Category

### `dim_supplier`

Contains supplier-level attributes such as:

- Supplier key
- Supplier ID
- Supplier name
- Country
- Rating

### `dim_warehouse`

Contains warehouse-level attributes such as:

- Warehouse key
- Warehouse ID
- Warehouse name
- City
- State

### `dim_date`

Contains time-based attributes such as:

- Date
- Day
- Month
- Month Name
- Quarter
- Year
- Week

---

# Fact Table

The central fact table is:

```text
fact_sales
```

The fact table contains transactional sales records connected to the dimension tables.

Important columns include:

- `sales_key`
- `order_id`
- `customer_key`
- `product_key`
- `supplier_key`
- `warehouse_key`
- `date_key`
- `quantity`
- `selling_price`
- `total_amount`
- `payment_amount`
- `shipping_cost`

The fact table is used as the primary analytical source for Power BI.

---

# Power BI Dashboard

The PostgreSQL star schema is connected to Microsoft Power BI to create interactive business intelligence dashboards.

The Power BI data model uses:

- `fact_sales` as the central fact table
- Dimension tables for filtering and analysis
- DAX measures for business KPIs
- Interactive slicers for dynamic analysis

The star schema follows the relationship structure:

```text
Dimension Tables
      │
      ▼
  fact_sales
      │
      ▼
Power BI Dashboards
```

---

# Dashboard Pages

## Page 1: Sales & Revenue Performance

This dashboard provides an overview of overall business performance.

### Key Metrics

- Total Revenue
- Total Orders
- Total Quantity Sold
- Average Order Value

### Analysis

- Revenue trends over time
- Revenue by product category
- Top-performing brands
- Top-performing products
- Supplier performance
- Regional sales performance

### Interactive Filters

- Year
- State
- Product Category
- Brand

---

## Page 2: Customer Analytics

This dashboard focuses on customer purchasing behavior.

### Key Analysis

- Customer order activity
- Customer revenue contribution
- Average customer revenue
- Customer purchase patterns
- Geographic customer distribution

The dashboard helps identify customer purchasing patterns and regional trends.

---

## Page 3: Product & Supplier Analytics

This dashboard analyzes product and supplier performance.

### Key Analysis

- Product sales performance
- Category-level revenue
- Supplier contribution
- Product demand
- Product-level sales trends

This allows businesses to identify:

- High-performing products
- Strong product categories
- Key suppliers
- Areas of product demand

---

## Page 4: Inventory & Logistics

This dashboard focuses on operational and logistics performance.

### Key Metrics

- Total Products
- Total Warehouses
- Total Shipping Cost
- Average Shipping Cost
- Inventory Levels
- Warehouse Activity

### Analysis

- Inventory distribution across warehouses
- Shipping cost by warehouse
- Orders processed by warehouse
- Product availability

This supports operational decision-making and warehouse planning.

---

# Key DAX Measures

The Power BI model uses DAX measures to calculate business metrics.

## Total Orders

```DAX
Total Orders =
DISTINCTCOUNT(fact_sales[order_id])
```

## Total Quantity

```DAX
Total Quantity =
SUM(fact_sales[quantity])
```

## Total Revenue

Because the fact table contains multiple rows for orders with multiple products, order-level totals must be aggregated carefully.

```DAX
Total Revenue =
SUMX(
    SUMMARIZE(
        fact_sales,
        fact_sales[order_id],
        "OrderAmount", MAX(fact_sales[total_amount])
    ),
    [OrderAmount]
)
```

## Average Order Value

```DAX
Average Order Value =
DIVIDE(
    [Total Revenue],
    [Total Orders]
)
```

---

# Data Quality and Validation Results

Data quality was treated as an important part of the RetailSphere ETL pipeline.

Before loading data into PostgreSQL, the transformed datasets were validated for:

- Row counts
- Column counts
- Null values
- Duplicate records
- Data consistency
- Referential integrity requirements

---

## Order-Item Deduplication

During data-quality analysis, duplicate order-item transactions were identified.

The original dataset contained:

| Metric | Records |
|---|---:|
| Original Order Items | 112,650 |
| Duplicate Records Removed | 10,225 |
| Cleaned Order Items | 102,425 |

Duplicate records were identified using the combination of:

```text
order_id
product_id
price
```

The cleaned dataset was used for downstream processing and fact-table generation.

This prevented duplicate transactional records from inflating sales analytics.

---

# Final Data Warehouse Volume

The final PostgreSQL database contains the following major datasets:

| Table | Records |
|---|---:|
| Customers | 99,441 |
| Orders | 99,441 |
| Order Items | 102,425 |
| Payments | 103,886 |
| Products | 32,951 |
| Suppliers | 3,095 |
| Warehouses | 5 |
| Employees | 100 |
| Inventory | 32,951 |
| Promotions | 300 |
| Shipments | 99,441 |

The analytical star schema contains:

| Dimension / Fact Table | Records |
|---|---:|
| `dim_customer` | 99,441 |
| `dim_product` | 32,951 |
| `dim_supplier` | 3,095 |
| `dim_warehouse` | 5 |
| `dim_date` | 616 |
| `fact_sales` | 102,425 |

---

# Project Results

RetailSphere successfully transformed raw e-commerce data into an end-to-end analytical platform.

The project achieved the following:

- Built a complete Python ETL pipeline
- Processed over 1 million geolocation records
- Processed over 99,000 customer records
- Processed over 99,000 orders
- Identified and removed 10,225 duplicate order-item records
- Reduced order-item records from 112,650 to 102,425
- Implemented data-quality validation before database loading
- Built a PostgreSQL operational database
- Designed and implemented a dimensional star schema
- Created five analytical dimension tables
- Loaded 102,425 cleaned sales transactions into the fact table
- Created relationships between fact and dimension tables
- Connected PostgreSQL to Power BI
- Built interactive business intelligence dashboards
- Enabled dynamic filtering by time, location, category, brand, and other business dimensions

The resulting platform supports analysis across:

- Sales
- Revenue
- Customers
- Products
- Suppliers
- Inventory
- Warehouses
- Logistics

---

---

## Project Structure

```text
RetailSphere/
│
├── data/
│   ├── olist_customers_dataset.csv
│   ├── olist_geolocation_dataset.csv
│   ├── olist_order_items_dataset.csv
│   ├── olist_order_payments_dataset.csv
│   ├── olist_order_reviews_dataset.csv
│   ├── olist_orders_dataset.csv
│   ├── olist_products_dataset.csv
│   ├── olist_sellers_dataset.csv
│   └── product_category_name_translation.csv
│
├── database/
│   ├── oltp/
│   │   ├── 00_data_cleaning.sql
│   │   ├── 00_data_quality.sql
│   │   ├── 02_create_tables.sql
│   │   └── 04_indexes.sql
│   │
│   └── queries/
│       ├── 01_basic_queries.sql
│       ├── 02_joins.sql
│       ├── 03_aggregations.sql
│       ├── 04_window_functions.sql
│       ├── 05_ctes.sql
│       ├── 06_subqueries.sql
│       ├── 07_business_kpis.sql
│       ├── 08_views.sql
│       ├── 09_procedures.sql
│       └── 10_triggers.sql
│
├── docs/
│   ├── data_profile_report.html
│   ├── RetailSphere_ERD.drawio
│   └── RetailSphere_ERD.drawio.bkp
│
├── etl/
│   ├── __init__.py
│   ├── config.py
│   ├── extract.py
│   ├── load.py
│   ├── main.py
│   ├── synthetic.py
│   ├── test_connection.py
│   ├── transform.py
│   ├── utils.py
│   └── validate.py
│
├── powerbi/
│   └── RetailSphere_Dashboard.pbix
│
├── warehouse/
│   ├── load_dimensions.py
│   ├── load_fact_sales.py
│   └── warehouse_schema.sql
│
├── .gitignore
├── LICENSE
├── README.md
└── requirements.txt

### ETL Modules

| File | Responsibility |
|---|---|
| `extract.py` | Loads raw CSV datasets |
| `transform.py` | Cleans and transforms source data |
| `synthetic.py` | Generates additional operational data |
| `validate.py` | Performs data-quality checks |
| `load.py` | Loads data into PostgreSQL |
| `main.py` | Orchestrates the complete ETL pipeline |

### Warehouse Modules

| File | Responsibility |
|---|---|
| `warehouse_schema.sql` | Creates the analytical star schema |
| `load_fact_sales.py` | Builds and loads the sales fact table |

---

# Installation and Setup

## Prerequisites

Before running RetailSphere, install:

- Python 3.11 or higher
- PostgreSQL
- pgAdmin 4
- Power BI Desktop
- Git

---

## 1. Clone the Repository

```bash
git clone <your-github-repository-url>
cd RetailSphere
```

Replace:

```text
<your-github-repository-url>
```

with your actual GitHub repository URL.

---

## 2. Create a Virtual Environment

```bash
python -m venv .venv
```

---

## 3. Activate the Virtual Environment

### Windows PowerShell

```powershell
.venv\Scripts\Activate.ps1
```

If PowerShell blocks script execution, run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
```

Then activate the environment again:

```powershell
.venv\Scripts\Activate.ps1
```

---

## 4. Install Dependencies

```bash
pip install -r requirements.txt
```

---

## 5. Configure PostgreSQL

Create a PostgreSQL database named:

```text
retailsphere
```

Example connection configuration:

```text
Host: localhost
Port: 5434
Database: retailsphere
Username: postgres
```

> The PostgreSQL port may vary depending on your local installation. Use the port configured in your PostgreSQL installation.

---

# Running the ETL Pipeline

Navigate to the ETL directory:

```powershell
cd etl
```

Run:

```powershell
python main.py
```

The pipeline performs:

```text
Extract
   ↓
Transform
   ↓
Synthetic Data Generation
   ↓
Validation
   ↓
Load into PostgreSQL
```

After successful execution, the operational tables are populated.

---

# Building the Analytical Warehouse

After the ETL pipeline has successfully loaded the operational database:

## 1. Create the Star Schema

Open:

```text
warehouse/warehouse_schema.sql
```

Execute the SQL script in pgAdmin against the `retailsphere` database.

This creates:

```text
dim_customer
dim_product
dim_supplier
dim_warehouse
dim_date
fact_sales
```

---

## 2. Load Dimension Tables

Populate the dimension tables using SQL statements based on the operational tables.

The expected dimension-table volumes are:

| Dimension | Expected Records |
|---|---:|
| `dim_customer` | 99,441 |
| `dim_product` | 32,951 |
| `dim_supplier` | 3,095 |
| `dim_warehouse` | 5 |
| `dim_date` | Approximately 616 |

Verify the dimension counts in pgAdmin before loading the fact table.

---

## 3. Load the Fact Table

Navigate to the warehouse directory:

```powershell
cd warehouse
```

Run:

```powershell
python load_fact_sales.py
```

The script:

1. Joins operational transaction tables
2. Resolves dimension keys
3. Matches order dates with the date dimension
4. Connects products with suppliers
5. Connects orders with customers
6. Connects shipments with warehouses
7. Creates the analytical sales dataset
8. Loads the result into `fact_sales`

Expected result:

```text
Rows Loaded: 102,425
Fact Table Loaded Successfully!
```

---

# Connecting Power BI

Open Power BI Desktop and connect to PostgreSQL.

Use:

```text
Server: localhost
Port: 5434
Database: retailsphere
```

Load the following tables:

```text
fact_sales
dim_customer
dim_product
dim_supplier
dim_warehouse
dim_date
```

---

# Power BI Data Model Relationships

The following relationships should exist:

```text
dim_customer[customer_key]
        1
        │
        │
        *
fact_sales[customer_key]
```

```text
dim_product[product_key]
        1
        │
        │
        *
fact_sales[product_key]
```

```text
dim_supplier[supplier_key]
        1
        │
        │
        *
fact_sales[supplier_key]
```

```text
dim_warehouse[warehouse_key]
        1
        │
        │
        *
fact_sales[warehouse_key]
```

```text
dim_date[date_key]
        1
        │
        │
        *
fact_sales[date_key]
```

The recommended relationship configuration is:

```text
Cardinality: One-to-Many (1:*)
Cross-filter direction: Single
```

The dimension tables should filter the `fact_sales` table.

---

# Data Validation Checklist

After loading the data warehouse, verify the following:

### Operational Layer

- Customers are loaded
- Orders are loaded
- Order items are loaded
- Payments are loaded
- Products are loaded
- Suppliers are loaded
- Warehouses are loaded
- Inventory is loaded
- Shipments are loaded

### Analytical Layer

- `dim_customer` contains approximately 99,441 records
- `dim_product` contains approximately 32,951 records
- `dim_supplier` contains approximately 3,095 records
- `dim_warehouse` contains 5 records
- `dim_date` contains approximately 616 records
- `fact_sales` contains 102,425 records

### Power BI

Verify that:

- Total Orders displays correctly
- Total Revenue displays correctly
- Total Quantity displays correctly
- Average Order Value displays correctly
- State slicers filter visuals
- Year slicers filter visuals
- Category slicers filter visuals
- Relationships work correctly

---

# Future Improvements

Potential future improvements include:

- Automating scheduled ETL execution
- Deploying PostgreSQL to a cloud environment
- Deploying the ETL pipeline to the cloud
- Adding incremental data loading
- Implementing Slowly Changing Dimensions
- Adding advanced customer segmentation
- Adding machine learning-based sales forecasting
- Implementing automated data-quality monitoring
- Adding CI/CD automation
- Adding role-based dashboard access
- Implementing real-time or near-real-time data ingestion

---

# Conclusion

RetailSphere demonstrates the complete lifecycle of an e-commerce data engineering and analytics project.

The platform combines:

```text
Raw Data
   ↓
Python ETL
   ↓
Data Validation
   ↓
PostgreSQL OLTP Database
   ↓
Dimensional Star Schema
   ↓
Fact Table
   ↓
Power BI
   ↓
Business Intelligence
```

The project demonstrates practical skills in:

- Data Engineering
- ETL Development
- Python
- Pandas
- SQL
- PostgreSQL
- Data Warehousing
- Dimensional Modeling
- Star Schema Design
- Data Quality Validation
- DAX
- Power BI
- Business Intelligence

RetailSphere provides a complete example of transforming raw transactional data into a structured analytical platform capable of supporting business reporting and decision-making.

                 RetailSphere
                      │
          ┌───────────┴───────────┐
          │                       │
     GitHub Repository        Amazon S3
          │                    raw/
          │                       │
          ▼                       ▼
     Python ETL  ─────────► Cloud Storage
          │
          ▼
   PostgreSQL Data Warehouse
          │
          ▼
      Power BI
          │
          ▼
     BI Dashboards