"""Load the CSV into SQLite, run queries.sql, write data.js for the dashboard."""
import json, sqlite3, pathlib, urllib.request
import pandas as pd

URL = "https://raw.githubusercontent.com/rfordatascience/tidytuesday/master/data/2020/2020-02-11/hotels.csv"
csv = pathlib.Path("data.csv")
if not csv.exists():
    urllib.request.urlretrieve(URL, csv)

df = pd.read_csv(csv)
db = sqlite3.connect(":memory:")
df.to_sql("t", db, index=False)

results = {}
for block in pathlib.Path("queries.sql").read_text().split("-- name: ")[1:]:
    name, sql = block.split("\n", 1)
    out = pd.read_sql(sql, db)
    print(f"\n== {name} ==\n{out.to_string(index=False)}")
    results[name.strip()] = out.to_dict("records")

pathlib.Path("data.js").write_text("const DATA = " + json.dumps(results) + ";")
