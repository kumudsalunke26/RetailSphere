from sqlalchemy import create_engine

DB_CONFIG = {
    "user": "postgres",
    "password": "1111",
    "host": "localhost",
    "port": "5434",
    "database": "retailsphere"
}

DATABASE_URL = (
    f"postgresql+psycopg2://"
    f"{DB_CONFIG['user']}:{DB_CONFIG['password']}"
    f"@{DB_CONFIG['host']}:"
    f"{DB_CONFIG['port']}/"
    f"{DB_CONFIG['database']}"
)

engine = create_engine(DATABASE_URL)