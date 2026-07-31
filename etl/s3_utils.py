import boto3
import pandas as pd
from io import BytesIO

# BUCKET_NAME = "retailsphere-kumud-cloud"
import os
from dotenv import load_dotenv

load_dotenv()

BUCKET_NAME = os.getenv("S3_BUCKET_NAME")

if not BUCKET_NAME:
    raise ValueError(
        "S3_BUCKET_NAME is not configured. "
        "Add it to the .env file."
    )

s3 = boto3.client("s3")


def read_csv_from_s3(file_key):
    """
    Read a CSV file from Amazon S3 into a Pandas DataFrame.
    """

    response = s3.get_object(
        Bucket=BUCKET_NAME,
        Key=file_key
    )

    return pd.read_csv(
        BytesIO(response["Body"].read())
    )