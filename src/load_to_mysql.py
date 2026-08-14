import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.engine import URL

# Load cleaned data
file_path = "data/cleaned/clean_ecommerce_data.csv"

df = pd.read_csv(file_path)

print("CSV loaded successfully!")
print("Rows:", len(df))

# MySQL connection
username = "root"
password = "Rahul@21"
host = "localhost"
port = 3306
database = "ecommerce_analytics"

connection_url = URL.create(
    "mysql+mysqlconnector",
    username=username,
    password=password,
    host=host,
    port=port,
    database=database
)

engine = create_engine(connection_url)

# Load data into MySQL
df.to_sql(
    "sales",
    con=engine,
    if_exists="replace",
    index=False,
    chunksize=5000
)

print("Data loaded into MySQL successfully!")
print("Table created: sales")