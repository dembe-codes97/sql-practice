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