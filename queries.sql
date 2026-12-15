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