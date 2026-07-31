# RetailSphere

## End-to-End E-Commerce Data Warehouse & Analytics Platform

RetailSphere is an end-to-end e-commerce data engineering and analytics platform designed to transform raw transactional data into a structured analytical system and actionable business insights.

The project implements a complete data pipeline that:

- Stores raw e-commerce datasets in Amazon S3
- Extracts cloud-hosted data using Python and boto3
- Cleans and transforms data using Python and Pandas
- Performs data-quality validation
- Loads transformed data into PostgreSQL
- Implements an operational relational database
- Builds a dimensional star schema for analytical workloads
- Creates a centralized sales fact table
- Connects the analytical warehouse to Power BI
- Provides interactive dashboards for sales, customers, products, suppliers, inventory, and logistics analysis

---

# Project Overview

RetailSphere simulates a real-world e-commerce data platform using the Brazilian E-Commerce Public Dataset by Olist as its primary source dataset.

The raw data contains information about:

- Customers
- Orders
- Order Items
- Payments
- Products
- Sellers
- Reviews
- Geolocation
- Product Categories

The overall data flow is:

    Raw Olist Data
          ↓
      Amazon S3
          ↓
    Python + boto3
          ↓
        Extract
          ↓
       Transform
          ↓
    Synthetic Data
      Generation
          ↓
       Validate
          ↓
    PostgreSQL
          ↓
    Star Schema
          ↓
      Power BI

The final platform provides an analytical foundation for exploring business performance across sales, customers, products, suppliers, inventory, warehouses, and logistics.

---

# Business Problem

E-commerce businesses generate large volumes of transactional data across multiple operational systems.

However, raw transactional data is often:

- Distributed across multiple files and tables
- Difficult to analyze directly
- Inconsistent in structure
- Not optimized for analytical workloads
- Difficult to use for business reporting
- Prone to duplicate or incomplete records

RetailSphere addresses this problem by creating a structured data engineering and analytics platform that transforms raw e-commerce data into a centralized analytical system.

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

# System Architecture

RetailSphere follows a layered data engineering and analytics architecture.

    ┌──────────────────────────────────────┐
    │        Olist E-Commerce Data         │
    │            Raw CSV Datasets          │
    └──────────────────┬───────────────────┘
                       │
                       ▼
    ┌──────────────────────────────────────┐
    │             Amazon S3                │
    │          Cloud Raw Storage            │
    │                                      │
    │    retailsphere-kumud-cloud          │
    └──────────────────┬───────────────────┘
                       │
                       │ boto3
                       ▼
    ┌──────────────────────────────────────┐
    │           Python Extraction          │
    │                                      │
    │     extract.py + s3_utils.py         │
    └──────────────────┬───────────────────┘
                       │
                       ▼
    ┌──────────────────────────────────────┐
    │        Transformation Layer          │
    │            transform.py              │
    │                                      │
    │     Cleaning & Feature Creation      │
    └──────────────────┬───────────────────┘
                       │
                       ▼
    ┌──────────────────────────────────────┐
    │      Synthetic Data Generation       │
    │             synthetic.py             │
    │                                      │
    │  Warehouses • Inventory • Logistics  │
    └──────────────────┬───────────────────┘
                       │
                       ▼
    ┌──────────────────────────────────────┐
    │          Data Quality Layer          │
    │             validate.py              │
    │                                      │
    │ Null • Duplicate • Consistency       │
    │             Checks                   │
    └──────────────────┬───────────────────┘
                       │
                       ▼
    ┌──────────────────────────────────────┐
    │             PostgreSQL               │
    │          Operational Database        │
    └──────────────────┬───────────────────┘
                       │
                       ▼
    ┌──────────────────────────────────────┐
    │        Analytical Data Warehouse     │
    │                                      │
    │          Dimensional Star Schema     │
    │                                      │
    │       Dimensions + fact_sales        │
    └──────────────────┬───────────────────┘
                       │
                       ▼
    ┌──────────────────────────────────────┐
    │              Power BI                │
    │        Interactive Dashboards        │
    └──────────────────────────────────────┘

## Architecture Summary

| Layer | Technology | Purpose |
|---|---|---|
| Raw Data Storage | Amazon S3 | Cloud-based storage of raw CSV datasets |
| Extraction | Python + boto3 | Retrieve CSV objects from S3 |
| Transformation | Python + Pandas | Clean and transform source data |
| Synthetic Data | Python + Faker | Generate additional operational datasets |
| Validation | Python | Perform data-quality checks |
| Operational Database | PostgreSQL | Store relational business data |
| Data Warehouse | PostgreSQL | Analytical star schema |
| Visualization | Power BI + DAX | Business intelligence and reporting |

---

# Technology Stack

## Programming and Data Processing

- Python 3.11+
- Pandas
- NumPy
- Faker
- SQLAlchemy
- boto3

## Cloud

- Amazon S3
- AWS CLI

## Database

- PostgreSQL
- SQL
- pgAdmin 4

## Data Visualization

- Microsoft Power BI
- DAX

## Development Tools

- Visual Studio Code
- Git
- GitHub
- Python Virtual Environment

## Documentation and Modeling

- Draw.io
- HTML Data Profiling Reports

---

# Dataset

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

## Source Data Volume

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

---

# Amazon S3 Integration

RetailSphere uses Amazon S3 as the cloud-based raw data storage layer.

The raw Olist datasets are stored as CSV objects in an Amazon S3 bucket and retrieved by the Python ETL pipeline using boto3.

## S3 Configuration

    Service: Amazon S3
    Integration Library: boto3
    Storage Type: Object Storage
    Data Format: CSV

The S3 bucket used during development is:

    retailsphere-kumud-cloud

AWS credentials are managed through the local AWS CLI configuration and are not stored in the repository.

## Cloud Data Flow

    Amazon S3
        │
        │ boto3
        ▼
    Python Extraction Layer
        │
        ▼
    Transformation
        │
        ▼
    Data Validation
        │
        ▼
    PostgreSQL
        │
        ▼
    Power BI

## S3 Utility

The `etl/s3_utils.py` module provides a reusable function for reading CSV objects directly from Amazon S3 into Pandas DataFrames.

    def read_csv_from_s3(file_key):
        ...

This allows the ETL pipeline to consume cloud-hosted data while keeping the transformation, validation, and loading stages modular.

## S3 Integration Benefits

- Centralized raw-data storage
- Separation of storage and processing
- Cloud-based data ingestion
- Reusable S3 extraction utility
- Integration with the Python ETL pipeline
- Foundation for future cloud automation

---

# ETL Pipeline

RetailSphere implements a Python-based ETL pipeline to extract, transform, validate, and load e-commerce data into PostgreSQL.

The complete pipeline is orchestrated through:

    etl/main.py

## ETL Workflow

    Amazon S3
       ↓
    Extract
       ↓
    Transform
       ↓
    Generate Synthetic Data
       ↓
    Validate
       ↓
    Load
       ↓
    PostgreSQL

## ETL Execution

From the project root:

    python -m etl.main

The pipeline performs the following steps.

## 1. Extract

The extraction layer retrieves raw CSV datasets from Amazon S3 using boto3 and loads them into Pandas DataFrames.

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

The extraction layer also supports local data sources for development and testing.

## 2. Transform

The transformation layer:

- Renames columns
- Creates business-friendly fields
- Generates synthetic customer information
- Maps product categories
- Assigns suppliers to products
- Calculates order totals from payment data
- Creates standardized order-item records
- Adds additional business attributes

## 3. Generate Synthetic Data

Additional operational datasets are generated to simulate a more complete e-commerce platform.

These include:

- Warehouses
- Employees
- Inventory
- Promotions
- Shipments
- Returns

## 4. Validate

The validation layer checks:

- Row counts
- Column counts
- Null values
- Duplicate records
- Data consistency
- Referential integrity requirements

## 5. Load

The final transformed datasets are loaded into PostgreSQL in dependency order.

Parent tables are loaded before dependent tables to maintain database integrity.

---

# Database Design

RetailSphere uses PostgreSQL as the central database platform.

The project contains two major database layers:

1. Operational Database (OLTP)
2. Analytical Data Warehouse (Star Schema)

---

# Operational Database (OLTP)

The operational layer stores transformed e-commerce data in relational tables.

The main operational tables include:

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

The operational database is designed to store detailed transactional and business data.

---

# Analytical Data Warehouse

The analytical layer uses a dimensional star schema designed for reporting and business intelligence workloads.

## Dimension Tables

    dim_customer
    dim_product
    dim_supplier
    dim_warehouse
    dim_date

## Fact Table

    fact_sales

## Star Schema Relationships

    dim_customer  1 ───────── *  fact_sales
    dim_product   1 ───────── *  fact_sales
    dim_supplier  1 ───────── *  fact_sales
    dim_warehouse 1 ───────── *  fact_sales
    dim_date      1 ───────── *  fact_sales

The dimension tables provide descriptive context while `fact_sales` stores the central transactional measures used for analysis.

---

# Dimension Tables

## dim_customer

Contains customer-level attributes such as:

- Customer key
- Customer ID
- Name
- City
- State
- Country

## dim_product

Contains product-level attributes such as:

- Product key
- Product ID
- Product name
- Brand
- Category

## dim_supplier

Contains supplier-level attributes such as:

- Supplier key
- Supplier ID
- Supplier name
- Country
- Rating

## dim_warehouse

Contains warehouse-level attributes such as:

- Warehouse key
- Warehouse ID
- Warehouse name
- City
- State

## dim_date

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

    fact_sales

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

The recommended relationship configuration is:

    Cardinality: One-to-Many (1:*)
    Cross-filter direction: Single

The dimension tables filter the `fact_sales` table.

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

## Page 2: Customer Analytics

This dashboard focuses on customer purchasing behavior.

### Key Analysis

- Customer order activity
- Customer revenue contribution
- Average customer revenue
- Customer purchase patterns
- Geographic customer distribution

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

---

# Key DAX Measures

## Total Orders

    Total Orders =
    DISTINCTCOUNT(fact_sales[order_id])

## Total Quantity

    Total Quantity =
    SUM(fact_sales[quantity])

## Total Revenue

Because the fact table contains multiple rows for orders with multiple products, order-level totals must be aggregated carefully.

    Total Revenue =
    SUMX(
        SUMMARIZE(
            fact_sales,
            fact_sales[order_id],
            "OrderAmount", MAX(fact_sales[total_amount])
        ),
        [OrderAmount]
    )

## Average Order Value

    Average Order Value =
    DIVIDE(
        [Total Revenue],
        [Total Orders]
    )

---

# Data Quality and Validation

Data quality was treated as an important part of the RetailSphere ETL pipeline.

Before loading data into PostgreSQL, the transformed datasets were validated for:

- Row counts
- Column counts
- Null values
- Duplicate records
- Data consistency
- Referential integrity requirements

---

# Order-Item Deduplication

During data-quality analysis, duplicate order-item transactions were identified.

| Metric | Records |
|---|---:|
| Original Order Items | 112,650 |
| Duplicate Records Removed | 10,225 |
| Cleaned Order Items | 102,425 |

Duplicate records were identified using the combination of:

    order_id
    product_id
    price

The cleaned dataset was used for downstream processing and fact-table generation.

This prevented duplicate transactional records from inflating sales analytics.

---

# Project Achievements

The project achieved the following:

- Built a complete Python ETL pipeline
- Integrated Amazon S3 with the ETL pipeline using boto3
- Implemented a reusable S3 extraction utility
- Processed over 1 million geolocation records
- Processed over 99,000 customer records
- Processed over 99,000 orders
- Identified and removed duplicate order-item records
- Implemented data-quality validation before database loading
- Built a PostgreSQL operational database
- Designed and implemented a dimensional star schema
- Created analytical dimension tables
- Loaded cleaned sales transactions into the fact table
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

# Project Structure

    RetailSphere/
    │
    ├── data/
    │   └── raw/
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
    │   └── RetailSphere_ERD.drawio
    │
    ├── etl/
    │   ├── __init__.py
    │   ├── config.py
    │   ├── extract.py
    │   ├── load.py
    │   ├── main.py
    │   ├── s3_utils.py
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

---

# ETL Modules

| File | Responsibility |
|---|---|
| `extract.py` | Extracts raw datasets from S3 or local sources |
| `s3_utils.py` | Reads CSV objects from Amazon S3 using boto3 |
| `transform.py` | Cleans and transforms source data |
| `synthetic.py` | Generates additional operational data |
| `validate.py` | Performs data-quality checks |
| `load.py` | Loads data into PostgreSQL |
| `main.py` | Orchestrates the complete ETL pipeline |

---

# Warehouse Modules

| File | Responsibility |
|---|---|
| `warehouse_schema.sql` | Creates the analytical star schema |
| `load_dimensions.py` | Builds and loads dimension tables |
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
- AWS CLI
- An AWS account with appropriate S3 access

## 1. Clone the Repository

    git clone <your-github-repository-url>
    cd RetailSphere

## 2. Create a Virtual Environment

    python -m venv .venv

## 3. Activate the Virtual Environment

### Windows PowerShell

    .venv\Scripts\Activate.ps1

If PowerShell blocks script execution:

    Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned

Then activate the environment:

    .venv\Scripts\Activate.ps1

## 4. Install Dependencies

    pip install -r requirements.txt

## 5. Configure AWS CLI

Configure AWS credentials locally:

    aws configure

Verify the AWS CLI installation:

    aws --version

AWS credentials should never be committed to GitHub. The project does not store access keys or secret keys in source code.

## 6. Configure Amazon S3

Create or use an S3 bucket and upload the raw CSV datasets.

Example bucket:

    retailsphere-kumud-cloud

The ETL extraction layer retrieves the files using boto3.

## 7. Configure PostgreSQL

Create a PostgreSQL database named:

    retailsphere

Example local configuration:

    Host: localhost
    Port: 5434
    Database: retailsphere
    Username: postgres

The PostgreSQL port may vary depending on the local installation.

## 8. Run the ETL Pipeline

From the project root:

    python -m etl.main

The pipeline extracts the data, performs transformations, validates the datasets, and loads the results into PostgreSQL.

---

# Connecting Power BI

Open Power BI Desktop and connect to PostgreSQL.

Example configuration:

    Server: localhost
    Port: 5434
    Database: retailsphere

Load the following analytical tables:

    fact_sales
    dim_customer
    dim_product
    dim_supplier
    dim_warehouse
    dim_date

---

# Power BI Data Model Relationships

The following relationships should exist:

    dim_customer[customer_key]
            1
            │
            │
            *
    fact_sales[customer_key]

    dim_product[product_key]
            1
            │
            │
            *
    fact_sales[product_key]

    dim_supplier[supplier_key]
            1
            │
            │
            *
    fact_sales[supplier_key]

    dim_warehouse[warehouse_key]
            1
            │
            │
            *
    fact_sales[warehouse_key]

    dim_date[date_key]
            1
            │
            │
            *
    fact_sales[date_key]

Recommended configuration:

    Cardinality: One-to-Many (1:*)
    Cross-filter direction: Single

The dimension tables filter the fact_sales table.

---

# Data Validation Checklist

After loading the data warehouse, verify the following.

## Operational Layer

- Customers are loaded
- Orders are loaded
- Order items are loaded
- Payments are loaded
- Products are loaded
- Suppliers are loaded
- Warehouses are loaded
- Inventory is loaded
- Shipments are loaded

## Analytical Layer

- dim_customer contains the expected customer records
- dim_product contains the expected product records
- dim_supplier contains the expected supplier records
- dim_warehouse contains warehouse records
- dim_date contains the required date range
- fact_sales contains the cleaned sales transactions

## Power BI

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

The platform combines cloud-based raw-data storage with a Python ETL pipeline, relational database design, dimensional modeling, and business intelligence.

    Olist Raw Data
          ↓
      Amazon S3
          ↓
    Python + boto3
          ↓
      ETL Pipeline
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

The project demonstrates practical skills in:

- Data Engineering
- ETL Development
- Python
- Pandas
- boto3
- Amazon S3
- SQL
- PostgreSQL
- Data Warehousing
- Dimensional Modeling
- Star Schema Design
- Data Quality Validation
- DAX
- Power BI
- Business Intelligence

RetailSphere provides a practical example of transforming raw transactional data into a structured analytical platform capable of supporting business reporting and decision-making.

---

# Key Takeaway

RetailSphere demonstrates an end-to-end data engineering workflow:

    RetailSphere
         │
         ├── GitHub Repository
         │
         ├── Amazon S3
         │      └── Raw Data Layer
         │
         ├── Python ETL
         │      ├── Extract
         │      ├── Transform
         │      ├── Validate
         │      └── Load
         │
         ├── PostgreSQL
         │      ├── OLTP Database
         │      └── Analytical Warehouse
         │
         └── Power BI
                └── BI Dashboards

RetailSphere = Cloud-integrated data ingestion + ETL + PostgreSQL + Data Warehouse + Power BI