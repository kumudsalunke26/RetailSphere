from config import engine
import pandas as pd


print("\nLoading Fact Table...\n")


query = """
WITH payment_totals AS (

    SELECT
        order_id,
        SUM(payment_amount) AS payment_amount

    FROM payments

    GROUP BY order_id
)

SELECT

    o.order_id,

    dc.customer_key,

    dp.product_key,

    ds.supplier_key,

    dw.warehouse_key,

    dd.date_key,

    oi.quantity,

    oi.selling_price,

    o.total_amount,

    COALESCE(pt.payment_amount, 0) AS payment_amount,

    s.shipping_cost

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

LEFT JOIN payment_totals pt
    ON o.order_id = pt.order_id

LEFT JOIN shipments s
    ON o.order_id = s.order_id

JOIN products pr
    ON oi.product_id = pr.product_id

JOIN dim_customer dc
    ON o.customer_id = dc.customer_id

JOIN dim_product dp
    ON pr.product_id = dp.product_id

JOIN dim_supplier ds
    ON pr.supplier_id = ds.supplier_id

JOIN dim_warehouse dw
    ON s.warehouse_id = dw.warehouse_id

JOIN dim_date dd
    ON DATE(o.order_date) = dd.date_key;
"""


fact = pd.read_sql(query, engine)

print(f"Rows Loaded: {len(fact):,}")


with engine.begin() as conn:

    conn.exec_driver_sql(
        "TRUNCATE TABLE fact_sales RESTART IDENTITY CASCADE;"
    )


fact.to_sql(
    "fact_sales",
    engine,
    if_exists="append",
    index=False
)


print("\nFact Table Loaded Successfully!")