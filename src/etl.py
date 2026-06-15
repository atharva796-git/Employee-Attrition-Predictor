import pandas as pd
import sqlite3
import os


DATA_PATH = "data/WA_Fn-UseC_-HR-Employee-Attrition.csv"
DB_PATH = "data/attrition.db"

def load_to_sqlite():
    df = pd.read_csv(DATA_PATH)
    print(f"Loaded {len(df)} rows, {len(df.columns)} columns")

    conn = sqlite3.connect(DB_PATH)

    df.to_sql("employees", conn, if_exists="replace", index=False)
    print("Data written to SQLite table: employees")

    conn.close()

if __name__ == "__main__":
    load_to_sqlite()