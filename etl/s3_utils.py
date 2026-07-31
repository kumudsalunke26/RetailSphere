import boto3
import pandas as pd
from io import BytesIO

BUCKET_NAME = "retailsphere-kumud-cloud"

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