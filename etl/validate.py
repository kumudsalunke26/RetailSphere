import pandas as pd


def validate(transformed):

    print("\n========== Validation ==========\n")

    for table, df in transformed.items():

        print(f"{table}")

        print(f"Rows : {len(df)}")

        print(f"Columns : {len(df.columns)}")

        print(f"Null Values : {df.isnull().sum().sum()}")

        print(f"Duplicates : {df.duplicated().sum()}")

        print("-"*40)

        # returns table can be empty initially
        if df.empty and table != "returns":
         raise Exception(f"{table} is empty")
    print("\nValidation Passed.\n")