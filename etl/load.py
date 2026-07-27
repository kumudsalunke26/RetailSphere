from sqlalchemy import text
from config import engine

# ----------------------------------------------------
# Load order (Parent tables first)
# ----------------------------------------------------

LOAD_ORDER = [
    "categories",
    "suppliers",
    "warehouses",
    "customers",
    "products",
    "employees",
    "inventory",
    "orders",
    "order_items",
    "payments",
    "shipments",
    "reviews",
    "promotions",
    "returns"
]

# ----------------------------------------------------
# SERIAL columns to ignore
# ----------------------------------------------------

SERIAL_COLUMNS = {
    "categories": ["category_id"],
    "warehouses": ["warehouse_id"],
    "inventory": ["inventory_id"],
    "employees": ["employee_id"],
    "payments": ["payment_id"],
    "shipments": ["shipment_id"],
    "returns": ["return_id"],
    "promotions": ["promotion_id"],
    "order_items": ["order_item_id"]
}


# ----------------------------------------------------
# Truncate all tables
# ----------------------------------------------------

def truncate_tables():

    print("\n========== Clearing Database ==========\n")

    with engine.begin() as conn:

        conn.execute(text("""
            TRUNCATE TABLE
            returns,
            promotions,
            reviews,
            shipments,
            payments,
            order_items,
            orders,
            inventory,
            employees,
            products,
            warehouses,
            suppliers,
            categories,
            customers
            RESTART IDENTITY CASCADE;
        """))

    print("Database cleaned.\n")


# ----------------------------------------------------
# Load one table
# ----------------------------------------------------

def load_table(df, table):

    if table in SERIAL_COLUMNS:

        cols = SERIAL_COLUMNS[table]

        df = df.drop(
            columns=cols,
            errors="ignore"
        )

        print(f"Loading {table:<20} ({len(df):,} rows)", end=" ... ")

    df.to_sql(
    table,
    engine,
    if_exists="append",
    index=False,
    method="multi",
    chunksize=1000
)

print("✓")


# ----------------------------------------------------
# Load everything
# ----------------------------------------------------

def load_all(data):

    truncate_tables()

    print("========== Loading Tables ==========\n")

    for table in LOAD_ORDER:

        if table not in data:

            print(f"Skipping {table}")

            continue

        load_table(
            data[table],
            table
        )

    print("\nAll tables loaded successfully.\n")