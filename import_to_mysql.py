import os

import pandas as pd
from sqlalchemy import create_engine, URL

mysql_password = os.getenv("MYSQL_PASSWORD")
print("Password loaded:", mysql_password is not None)


# Load CSV
df = pd.read_csv("outputs/amazon_cleaned.csv")

print("CSV loaded successfully!")
print("Dataset Shape:", df.shape)

# MySQL Connection
connection_url = URL.create(
    drivername="mysql+pymysql",
    username="root",
    password=os.getenv("MYSQL_PASSWORD"),
    host="localhost",
    port=3306,
    database="ecommerce_pricing")

engine = create_engine(connection_url)

# Import into MySQL
df.to_sql(
    name="amazon_pricing_data",
    con=engine,
    if_exists="replace",
    index=False
)

print("Data imported into MySQL successfully!")

# Verify
result = pd.read_sql(
    "SELECT COUNT(*) AS total_records FROM amazon_pricing_data;",
    engine
)

print(result)

engine.dispose()
