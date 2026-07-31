# from pathlib import Path
# import pandas as pd

# BASE_DIR = Path(__file__).resolve().parent.parent

# RAW = BASE_DIR / "data" 


# FILES = {

#     "customers":"olist_customers_dataset.csv",

#     "orders":"olist_orders_dataset.csv",

#     "order_items":"olist_order_items_dataset.csv",

#     "payments":"olist_order_payments_dataset.csv",

#     "reviews":"olist_order_reviews_dataset.csv",

#     "products":"olist_products_dataset.csv",

#     "sellers":"olist_sellers_dataset.csv",

#     "geolocation":"olist_geolocation_dataset.csv",

#     "category_translation":"product_category_name_translation.csv"

# }


# def extract():

#     datasets = {}

#     print("\n========== Extract Phase ==========\n")

#     for name,file in FILES.items():

#         path = RAW/file

#         df = pd.read_csv(path)

#         datasets[name]=df

#         print(f"Loaded {name:<25} {df.shape}")

#     return datasets



from pathlib import Path
import pandas as pd
from .s3_utils import read_csv_from_s3

BASE_DIR = Path(__file__).resolve().parent.parent

RAW = BASE_DIR / "data"

# Set to True to read datasets from Amazon S3.
# Set to False to use local CSV files.
USE_S3 = True

BUCKET_PREFIX = "raw"


FILES = {

    "customers": "olist_customers_dataset.csv",

    "orders": "olist_orders_dataset.csv",

    "order_items": "olist_order_items_dataset.csv",

    "payments": "olist_order_payments_dataset.csv",

    "reviews": "olist_order_reviews_dataset.csv",

    "products": "olist_products_dataset.csv",

    "sellers": "olist_sellers_dataset.csv",

    "geolocation": "olist_geolocation_dataset.csv",

    "category_translation": "product_category_name_translation.csv"

}


def extract():

    datasets = {}

    print("\n========== Extract Phase ==========\n")

    for name, file in FILES.items():

        if USE_S3:

            file_key = f"{BUCKET_PREFIX}/{file}"

            df = read_csv_from_s3(file_key)

            print(
                f"Loaded {name:<25} "
                f"{df.shape} [S3]"
            )

        else:

            path = RAW / file

            df = pd.read_csv(path)

            print(
                f"Loaded {name:<25} "
                f"{df.shape} [LOCAL]"
            )

        datasets[name] = df

    return datasets