import boto3
from botocore.exceptions import ClientError

BUCKET_NAME = "retailsphere-kumud-cloud"

s3 = boto3.client("s3")


def check_s3():

    print("\n========== AWS Cloud Health Check ==========\n")

    try:
        s3.head_bucket(Bucket=BUCKET_NAME)
        print("✅ S3 bucket accessible")

        response = s3.list_objects_v2(
            Bucket=BUCKET_NAME,
            Prefix="raw/",
            MaxKeys=5
        )

        objects = response.get("Contents", [])

        if objects:
            print("✅ Raw data folder accessible")
            print("\nSample objects:")

            for obj in objects:
                print(f"   • {obj['Key']}")

        else:
            print("⚠️ raw/ folder is empty")

        print("\n✅ AWS Cloud Health Check Passed!")

    except ClientError as e:
        print("❌ AWS Cloud Health Check Failed")
        print(e)


if __name__ == "__main__":
    check_s3()