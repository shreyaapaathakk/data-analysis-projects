
import pandas as pd
import sqlite3
from pathlib import Path

# 1. Define project paths
BASE_DIR = Path(__file__).resolve().parent

EXCEL_PATH = BASE_DIR / "data" / "Online Retail.xlsx"
DB_PATH = BASE_DIR / "customer_analysis.db"

# 2. Check whether the Excel file exists
if not EXCEL_PATH.exists():
    raise FileNotFoundError(
        f"Dataset not found: {EXCEL_PATH}"
    )

print("Excel file found successfully!")

# 3. Read the Excel dataset
print("Loading Excel dataset...")

df = pd.read_excel(
    EXCEL_PATH,
    engine="openpyxl"
)

print("Dataset loaded successfully!")
print("Original dataset shape:", df.shape)

# 4. Connect to SQLite database
connection = sqlite3.connect(DB_PATH)

# 5. Import data into SQLite
print("Importing data into SQLite...")

df.to_sql(
    name="raw_online_retail",
    con=connection,
    if_exists="replace",
    index=False,
    chunksize=10000
)

print("Data imported successfully!")

# 6. Verify the imported record count
result = pd.read_sql_query(
    "SELECT COUNT(*) AS total_records FROM raw_online_retail",
    connection
)

print("\nImported records:")
print(result)

# 7. Display first five records
print("\nFirst five records:")

sample = pd.read_sql_query(
    "SELECT * FROM raw_online_retail LIMIT 5",
    connection
)

print(sample)

# 8. Close database connection
connection.close()

print("\nDatabase connection closed.")
print("Import process completed successfully!")

