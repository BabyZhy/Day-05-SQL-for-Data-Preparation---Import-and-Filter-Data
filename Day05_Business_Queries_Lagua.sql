--Scenario 1 — Restocking Alert
SELECT *
FROM inventory
WHERE quantity_on_hand <= reorder_level
ORDER BY quantity_on_hand ASC;
-- Result: 4 rows returned

/* The query shows all inventory items that are already at or below their reorder 
level. These products need immediate restocking to avoid shortages. */



--Scenario 2 — Regional Sales Analysis
SELECT customer_name, product_name, city, total_amount
FROM sales
WHERE region = 'NCR'
AND total_amount >= 10000
ORDER BY total_amount DESC;
-- Result: 8 rows returned

/* The results display high-value sales transactions from the NCR region 
worth ₱10,000 or more. This helps the marketing team identify top customers 
and products generating large sales. */




--Scenario 3 — Customer Outreach
SELECT first_name, last_name, city, total_orders, total_spent
FROM customers
WHERE city IN ('Manila', 'Makati', 'Quezon City', 'Pasig')
AND total_orders > 5;
-- Result: 9 rows returned

/* The query identifies loyal customers in Metro Manila who have placed more than 5 
orders. These customers are good candidates for promotions, rewards, or customer 
engagement programs. */




--Scenario 4 — Product Search
SELECT item_name, warehouse, quantity_on_hand, unit_cost
FROM inventory
WHERE item_name LIKE '%Keyboard%';
-- Result: 1 row returned

/* The results show all inventory items related to keyboards along with their 
warehouse location, available stock, and unit cost. This helps customer service 
quickly answer product availability inquiries. */




--Scenario 5 — Q2 Payment Analysis
SELECT sale_date, customer_name, product_name,
       total_amount, payment_method
FROM sales
WHERE sale_date BETWEEN '2025-04-01' AND '2025-06-30'
AND payment_method = 'GCash'
ORDER BY sale_date ASC;
-- Result: 4 rows returned

/* The query lists all Q2 2025 sales transactions paid through GCash. 
This report helps the finance team analyze digital payment usage during 
the second quarter of 2025.*/