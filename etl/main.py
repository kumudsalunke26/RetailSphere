# from extract import extract_data


# def main():
#     datasets = extract_data()

#     print("=" * 70)
#     print("RetailSphere - Dataset Summary")
#     print("=" * 70)

#     for name, df in datasets.items():
#         print(
#             f"{name:<22} Rows: {len(df):>8}   Columns: {len(df.columns)}"
#         )


# if __name__ == "__main__":
#     main()

from extract import extract_data
from validation import profile_dataset


def main():

    datasets = extract_data()

    print("=" * 80)
    print("RetailSphere ETL Pipeline")
    print("=" * 80)

    for name, df in datasets.items():
        profile_dataset(name, df)


if __name__ == "__main__":
    main()