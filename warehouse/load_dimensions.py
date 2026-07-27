import pandas as pd
from config import engine

print("\nLoading Dimension Tables...\n")

with engine.begin() as conn:
    conn.exec_driver_sql("""
        TRUNCATE TABLE
        dim_customer,
        dim_product,
        dim_supplier,
        dim_warehouse,
        dim_date
        RESTART IDENTITY CASCADE;
    """)

print("Existing dimension data cleared.\n")

# ----------------------------------------------------
# Customer Dimension
# ----------------------------------------------------

customers = pd.read_sql("SELECT * FROM customers", engine)

dim_customer = customers[
    [
        "customer_id",
        "first_name",
        "last_name",
        "city",
        "state",
        "country"
    ]
]

dim_customer.to_sql(
    "dim_customer",
    engine,
    if_exists="append",
    index=False
)

print("✓ dim_customer loaded")

# ----------------------------------------------------
# Supplier Dimension
# ----------------------------------------------------

suppliers = pd.read_sql("SELECT * FROM suppliers", engine)

dim_supplier = suppliers[
    [
        "supplier_id",
        "supplier_name",
        "country",
        "rating"
    ]
]

dim_supplier.to_sql(
    "dim_supplier",
    engine,
    if_exists="append",
    index=False
)

print("✓ dim_supplier loaded")

# ----------------------------------------------------
# Product Dimension
# ----------------------------------------------------

query = """
SELECT
p.product_id,
p.product_name,
p.brand,
c.category_name
FROM products p
LEFT JOIN categories c
ON p.category_id=c.category_id
"""

dim_product = pd.read_sql(query, engine)

dim_product.to_sql(
    "dim_product",
    engine,
    if_exists="append",
    index=False
)

print("✓ dim_product loaded")

# ----------------------------------------------------
# Warehouse Dimension
# ----------------------------------------------------

warehouses = pd.read_sql(
    "SELECT * FROM warehouses",
    engine
)

dim_warehouse = warehouses[
    [
        "warehouse_id",
        "warehouse_name",
        "city",
        "state"
    ]
]

dim_warehouse.to_sql(
    "dim_warehouse",
    engine,
    if_exists="append",
    index=False
)

print("✓ dim_warehouse loaded")

# ----------------------------------------------------
# Date Dimension
# ----------------------------------------------------

orders = pd.read_sql(
    "SELECT order_date FROM orders",
    engine
)

orders["order_date"] = pd.to_datetime(orders["order_date"])

dates = pd.DataFrame()

dates["date_key"] = orders["order_date"].dt.date

dates = dates.drop_duplicates()

dates["day"] = pd.to_datetime(dates["date_key"]).dt.day
dates["month"] = pd.to_datetime(dates["date_key"]).dt.month
dates["month_name"] = pd.to_datetime(dates["date_key"]).dt.month_name()
dates["quarter"] = pd.to_datetime(dates["date_key"]).dt.quarter
dates["year"] = pd.to_datetime(dates["date_key"]).dt.year
dates["week"] = pd.to_datetime(dates["date_key"]).dt.isocalendar().week

dates.to_sql(
    "dim_date",
    engine,
    if_exists="append",
    index=False
)

print("✓ dim_date loaded")

print("\nAll Dimension Tables Loaded Successfully!")