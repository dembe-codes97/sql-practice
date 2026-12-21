CREATE TABLE drinks (id INTEGER PRIMARY KEY, name TEXT, price REAL, category TEXT);
INSERT INTO drinks VALUES (1, 'Americano', 1.5, 'hot');
INSERT INTO drinks VALUES (2, 'Iced Latte', 2.0, 'cold');
INSERT INTO drinks VALUES (3, 'Cappuccino', 1.8, 'hot');
INSERT INTO drinks VALUES (4, 'Flat White', 2.2, 'hot');
INSERT INTO drinks VALUES (5, 'Cold Brew', 2.4, 'cold');
INSERT INTO drinks VALUES (6, 'Mocha', 2.5, 'hot');
INSERT INTO drinks VALUES (7, 'Iced Tea', 1.2, 'cold');


CREATE TABLE orders (id INTEGER PRIMARY KEY, drink_id INTEGER, quantity INTEGER, customer TEXT);
INSERT INTO orders VALUES (1, 1, 2, 'Customer A');
INSERT INTO orders VALUES (2, 3, 1, 'Customer B');
INSERT INTO orders VALUES (3, 6, 3, 'Customer A');
INSERT INTO orders VALUES (4, 2, 1, 'Customer C');
INSERT INTO orders VALUES (5, 1, 1, 'Customer C');
INSERT INTO orders VALUES (6, 7, 2, 'Customer B');

CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT);
INSERT INTO customers VALUES (1, 'Customer A');
INSERT INTO customers VALUES (2, 'Customer B');
INSERT INTO customers VALUES (3, 'Customer C');

ALTER TABLE orders ADD COLUMN customer_id INTEGER;
UPDATE orders SET customer_id = 1 WHERE customer = 'Customer A';
UPDATE orders SET customer_id = 2 WHERE customer = 'Customer B';
UPDATE orders SET customer_id = 3 WHERE customer = 'Customer C';

