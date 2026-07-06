from pathlib import Path
import pandas as pd

BASE_DIR = Path(__file__).resolve().parent.parent
RAW = BASE_DIR / "data" / "raw"


def extract_data():
    datasets = {
        "customers": pd.read_csv(RAW / "olist_customers_dataset.csv"),
        "orders": pd.read_csv(RAW / "olist_orders_dataset.csv"),
        "order_items": pd.read_csv(RAW / "olist_order_items_dataset.csv"),
        "payments": pd.read_csv(RAW / "olist_order_payments_dataset.csv"),
        "reviews": pd.read_csv(RAW / "olist_order_reviews_dataset.csv"),
        "products": pd.read_csv(RAW / "olist_products_dataset.csv"),
        "sellers": pd.read_csv(RAW / "olist_sellers_dataset.csv"),
        "geolocation": pd.read_csv(RAW / "olist_geolocation_dataset.csv"),
        "category_translation": pd.read_csv(
            RAW / "product_category_name_translation.csv"
        ),
    }

    return datasets