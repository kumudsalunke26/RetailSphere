import pandas as pd
import numpy as np
from faker import Faker
import random

fake = Faker()


def transform(data):

    transformed = {}

    # =====================================================
    # CUSTOMERS
    # =====================================================

    customers = data["customers"].copy()

    customers["first_name"] = [
        fake.first_name() for _ in range(len(customers))
    ]

    customers["last_name"] = [
        fake.last_name() for _ in range(len(customers))
    ]

    customers["email"] = [
        fake.email() for _ in range(len(customers))
    ]

    customers["phone"] = [
        fake.phone_number()[:20]
        for _ in range(len(customers))
    ]

    customers["country"] = "Brazil"

    customers["registration_date"] = pd.Timestamp("2017-01-01")

    customers = customers.rename(columns={
        "customer_city": "city",
        "customer_state": "state"
    })

    transformed["customers"] = customers[
        [
            "customer_id",
            "customer_unique_id",
            "first_name",
            "last_name",
            "email",
            "phone",
            "city",
            "state",
            "country",
            "registration_date"
        ]
    ]

    # =====================================================
    # CATEGORIES
    # =====================================================

    translation = data["category_translation"]

    categories = translation.copy()

    categories["category_id"] = range(
        1,
        len(categories) + 1
    )

    categories = categories.rename(columns={
        "product_category_name_english":
        "category_name"
    })

    transformed["categories"] = categories[
        [
            "category_id",
            "category_name"
        ]
    ]

    # =====================================================
    # SUPPLIERS
    # =====================================================

    sellers = data["sellers"].copy()

    suppliers = pd.DataFrame()

    suppliers["supplier_id"] = sellers["seller_id"]

    suppliers["supplier_name"] = [
        fake.company()
        for _ in range(len(sellers))
    ]

    suppliers["contact_email"] = [
        fake.company_email()
        for _ in range(len(sellers))
    ]

    suppliers["country"] = "Brazil"

    suppliers["rating"] = np.round(
        np.random.uniform(
            3.5,
            5.0,
            len(sellers)
        ),
        1
    )

    transformed["suppliers"] = suppliers

    # =====================================================
    # PRODUCTS
    # =====================================================

    products = data["products"].copy()

    mapping = dict(zip(
        translation["product_category_name"],
        categories["category_id"]
    ))

    products["category_id"] = products[
        "product_category_name"
    ].map(mapping)

    supplier_ids = suppliers[
        "supplier_id"
    ].tolist()

    products["supplier_id"] = np.random.choice(
        supplier_ids,
        len(products)
    )

    products["product_name"] = [
        fake.word().title()
        for _ in range(len(products))
    ]

    products["brand"] = [
        fake.company()
        for _ in range(len(products))
    ]

    products["selling_price"] = np.round(
        np.random.uniform(
            50,
            5000,
            len(products)
        ),
        2
    )

    products["cost_price"] = (
        products["selling_price"] * 0.7
    ).round(2)

    products["weight"] = (
        products[
            "product_weight_g"
        ].fillna(500) / 1000
    ).round(2)

    transformed["products"] = products[
        [
            "product_id",
            "category_id",
            "supplier_id",
            "product_name",
            "brand",
            "cost_price",
            "selling_price",
            "weight"
        ]
    ]

    # =====================================================
    # ORDERS
    # =====================================================

    orders = data["orders"].copy()

    orders = orders.rename(columns={
        "order_purchase_timestamp":
        "order_date",

        "order_status":
        "status"
    })

    payments = data["payments"]

    totals = payments.groupby(
        "order_id"
    )[
        "payment_value"
    ].sum().reset_index()

    totals.columns = [
        "order_id",
        "total_amount"
    ]

    orders = orders.merge(
        totals,
        on="order_id",
        how="left"
    )

    transformed["orders"] = orders[
        [
            "order_id",
            "customer_id",
            "order_date",
            "status",
            "total_amount"
        ]
    ]

    # =====================================================
    # ORDER ITEMS
    # =====================================================

    # =====================================================
    # ORDER ITEMS
    # =====================================================

    items = data["order_items"].copy()

    # Remove exact duplicate order-item transactions
    items = items.drop_duplicates(
        subset=[
            "order_id",
            "product_id",
            "price"
        ]
    )

    print(
        f"Removed duplicate order-item rows. "
        f"Remaining rows: {len(items):,}"
    )

    transformed["order_items"] = pd.DataFrame({

        "order_id": items["order_id"],

        "product_id": items["product_id"],

        "quantity": 1,

        "selling_price": items["price"],

        "discount": 0

    })
    # =====================================================
    # PAYMENTS
    # =====================================================

    payments = data["payments"].copy()

    payments["payment_status"] = "Paid"

    payments["payment_date"] = pd.NaT

    payments = payments.rename(columns={
        "payment_type": "payment_method",
        "payment_value": "payment_amount"
    })

    transformed["payments"] = payments[
        [
            "order_id",
            "payment_method",
            "payment_status",
            "payment_date",
            "payment_amount"
        ]
    ]

    # Remaining tables (shipments, warehouses, inventory,
    # reviews, promotions, returns, employees) will be
    # generated in synthetic.py

    return transformed