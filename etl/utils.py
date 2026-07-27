from sqlalchemy import text
from config import engine
import pandas as pd


def fetch_table(query):

    with engine.begin() as conn:

        return pd.read_sql(text(query), conn)


def category_mapping():

    df = fetch_table("""

        SELECT category_id,
               category_name

        FROM categories

    """)

    return dict(zip(df.category_name, df.category_id))


def supplier_mapping():

    df = fetch_table("""

        SELECT supplier_id

        FROM suppliers

    """)

    return df["supplier_id"].tolist()