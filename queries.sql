-- Show everything
SELECT * FROM drinks;
-- Hot drinks only
SELECT * FROM drinks WHERE category = 'hot';
-- Most expensive first
SELECT name, price FROM drinks ORDER BY price DESC;
-- How many drinks, and the average price
SELECT COUNT(*), ROUND(AVG(price), 2) FROM drinks;
-- Count and average price for each category
SELECT category, COUNT(*), ROUND(AVG(price), 2) FROM drinks GROUP BY category;


-- Each order with the drink name
SELECT orders.id, drinks.name, orders.quantity
FROM orders
JOIN drinks ON orders.drink_id = drinks.id;
-- Each order with its total price
SELECT orders.customer, drinks.name, drinks.price * orders.quantity AS total
FROM orders
JOIN drinks ON orders.drink_id = drinks.id;
-- How many of each drink were sold
SELECT drinks.name, SUM(orders.quantity) AS sold
FROM orders
JOIN drinks ON orders.drink_id = drinks.id
GROUP BY drinks.name;


-- Each order with the customer's name and the drink's name
SELECT customers.name AS customer, drinks.name AS drink, orders.quantity
FROM orders
JOIN drinks ON orders.drink_id = drinks.id
JOIN customers ON orders.customer_id = customers.id;
-- Only Customer A's orders
SELECT customers.name AS customer, drinks.name AS drink, orders.quantity
FROM orders
JOIN drinks ON orders.drink_id = drinks.id
JOIN customers ON orders.customer_id = customers.id
WHERE customers.name = 'Customer A';
-- Total spent by each customer
SELECT customers.name AS customer, ROUND(SUM(drinks.price * orders.quantity), 2) AS spent
FROM orders
JOIN drinks ON orders.drink_id = drinks.id
JOIN customers ON orders.customer_id = customers.id
GROUP BY customers.name;
-- Revenue for each drink
SELECT drinks.name, ROUND(SUM(drinks.price * orders.quantity), 2) AS revenue
FROM orders
JOIN drinks ON orders.drink_id = drinks.id
GROUP BY drinks.name;