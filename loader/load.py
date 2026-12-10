import csv, glob, os
import psycopg2

conn = psycopg2.connect(
    host=os.environ["PGHOST"], user=os.environ["PGUSER"],
    password=os.environ["PGPASSWORD"], dbname=os.environ["PGDATABASE"],
)
cur = conn.cursor()

for path in sorted(glob.glob("/data/*.csv")):
    name = (os.path.basename(path)
            .replace("olist_", "").replace("_dataset", "")
            .replace(".csv", ""))
    with open(path, encoding="utf-8-sig") as f:
        cols = next(csv.reader(f))
    col_sql = ", ".join(f'"{c}" TEXT' for c in cols)
    cur.execute(f'DROP TABLE IF EXISTS raw."{name}"')
    cur.execute(f'CREATE TABLE raw."{name}" ({col_sql})')
    with open(path, encoding="utf-8-sig") as f:
        cur.copy_expert(f'COPY raw."{name}" FROM STDIN WITH CSV HEADER', f)
    cur.execute(f'SELECT COUNT(*) FROM raw."{name}"')
    print(f"raw.{name}: {cur.fetchone()[0]} rows", flush=True)

conn.commit()
conn.close()