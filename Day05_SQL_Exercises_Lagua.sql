SELECT * FROM sales;


-- Part A, 
--Question 1: NCR sales above 10,000
SELECT *
FROM sales
WHERE region = 'NCR'
AND total_amount > 10000;
-- Result: 8 rows returned

--Question 2: sales from Manila OR Cebu City.
SELECT *
FROM sales
WHERE city = 'Manila'
OR city = 'Cebu City';
-- Result: 18 rows returned

--Question 3: sales that are NOT in the Accessories category.
SELECT *
FROM sales
WHERE category != 'Accessories';
-- Result: 26 rows returned

--Question 4: sales from the Visayas region where the payment_method is 'Credit Card'.
SELECT *
FROM sales
WHERE region = 'Visayas'
AND payment_method = 'Credit Card';
-- Result: 4 rows returned


--Question 5: sales where the category is 'Electronics' AND the quantity is greater than 1.
SELECT *
FROM sales
WHERE category = 'Electronics'
AND quantity > 1;
-- Result: 1 row returned

-- Part B, 
--Question 6: sales where total_amount is BETWEEN ₱2,000 AND ₱10,000.
SELECT *
FROM sales
WHERE total_amount BETWEEN 2000 AND 10000;
-- Result: 23 rows returned

--Question 7: sales from Q1 2025 (sale_date BETWEEN '2025-01-01' AND '2025-03-31').
SELECT *
FROM sales
WHERE sale_date BETWEEN '2025-01-01' AND '2025-03-31';
-- Result: 17 rows returned

--Question 8: sales where the city is IN ('Makati', 'Quezon City', 'Pasig').
SELECT *
FROM customers
WHERE city IN ('Makati', 'Quezon City', 'Pasig');
-- Result: 8 rows returned

--Question 9: sales where the product_name starts with 'Laptop' (use LIKE).
SELECT *
FROM sales
WHERE product_name LIKE 'Laptop%';
-- Result: 7 rows returned

--Question 10: sales where the product_name contains 'USB' anywhere in the name.
SELECT *
FROM sales
WHERE product_name LIKE '%USB%';
-- Result: 6 rows returned

-- Part C, 
--Question 11: sales sorted by total_amount from highest to lowest.
SELECT *
FROM sales
ORDER BY total_amount DESC;
-- Result: 50 rows returned

--Question 12:top 5 most expensive sales (highest total_amount).
SELECT *
FROM sales
ORDER BY total_amount DESC
LIMIT 5;
-- Result: 5 rows returned

--Question 13: sales in the Electronics category, sorted by sale_date (oldest first).
SELECT *
FROM sales
WHERE category = 'Electronics'
ORDER BY sale_date ASC;
-- Result: 16 rows returned

--Question 14: 10 most recent sales (by sale_date, newest first).
SELECT *
FROM sales
ORDER BY sale_date DESC
LIMIT 10;
-- Result: 10 rows returned

--Question 15: sales from the NCR region, sorted by category (A-Z), then by total_amount (highest first).
SELECT *
FROM sales
WHERE region = 'NCR'
ORDER BY category ASC, total_amount DESC;
-- Result: 27 rows returned