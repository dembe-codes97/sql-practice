import sqlite3

conn = sqlite3.connect("cafe.db")
cur = conn.cursor()

cur.execute("SELECT name, price FROM drinks WHERE category = 'hot'")
rows = cur.fetchall()

for name, price in rows:
    print(name, price)

conn.close()