from .extract import extract
from .transform import transform
from .synthetic import generate_synthetic
from .validate import validate
from .load import load_all


def main():

    print("\nRetailSphere ETL Started\n")

    data = extract()

    transformed = transform(data)

    transformed = generate_synthetic(transformed)

    validate(transformed)

    load_all(transformed)

    print("\nRetailSphere ETL Completed Successfully\n")


if __name__ == "__main__":
    main()