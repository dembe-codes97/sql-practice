import sqlite3

conn = sqlite3.connect('cafe.db')
cur=conn.cursor()
cur.execute(""" SELECT customers.name, drinks.name, orders.quantity
FROM orders
JOIN drinks ON orders.drink_id = drinks.id
JOIN customers ON orders.customer_id = customers.id
WHERE customers.name = 'customer C'""")
rows = cur.fetchall()

for customer, drink, quantity in rows:
    print(customer, 'bought', quantity, drink)
conn.close()


