from pathlib import Path
import pandas as pd

REPORT_DIR = Path(__file__).resolve().parent.parent / "docs"
REPORT_DIR.mkdir(exist_ok=True)

REPORT_FILE = REPORT_DIR / "data_profile_report.txt"


def profile_dataset(name: str, df: pd.DataFrame):

    with open(REPORT_FILE, "a", encoding="utf-8") as f:

        f.write("=" * 80 + "\n")
        f.write(f"{name.upper()}\n")
        f.write("=" * 80 + "\n")

        f.write(f"Rows : {df.shape[0]}\n")
        f.write(f"Columns : {df.shape[1]}\n\n")

        f.write("Missing Values\n")
        f.write(df.isnull().sum().to_string())
        f.write("\n\n")

        f.write("Duplicate Rows\n")
        f.write(str(df.duplicated().sum()))
        f.write("\n\n")

        f.write("Data Types\n")
        f.write(df.dtypes.to_string())
        f.write("\n\n\n")