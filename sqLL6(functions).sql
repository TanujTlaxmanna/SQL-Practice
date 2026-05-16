DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10, 2),
    quantity INT,
    added_date DATE,
    discount_rate NUMERIC(5, 2)
);

INSERT INTO products 
(product_name, category, price, quantity, added_date, discount_rate) 
VALUES
('Laptop', 'Electronics', 75000.50, 10, '2024-01-15', 10.00),
('Smartphone', 'Electronics', 45000.99, 25, '2024-02-20', 5.00),
('Headphones', 'Accessories', 1500.75, 50, '2024-03-05', 15.00),
('Office Chair', 'Furniture', 5500.00, 20, '2023-12-01', 20.00),
('Desk', 'Furniture', 8000.00, 15, '2023-11-20', 12.00),
('Monitor', 'Electronics', 12000.00, 8, '2024-01-10', 8.00),
('Printer', 'Electronics', 9500.50, 5, '2024-02-01', 7.50),
('Mouse', 'Accessories', 750.00, 40, '2024-03-18', 10.00),
('Keyboard', 'Accessories', 1250.00, 35, '2024-03-18', 10.00),
('Tablet', 'Electronics', 30000.00, 12, '2024-02-28', 5.00);

SELECT * FROM products;	

--
-- AGGREGATE FUNCTIONS
--

-- TOTAL QUANITITY OF ALL PRODUCTS
SELECT SUM(quantity) AS total_quantity FROM products;

-- TOTAL ELECTRONICS QUANTITY WORTH OVER 20000
SELECT SUM(quantity) AS total_electronics FROM products WHERE category = 'Electronics' AND price > 20000;


-- TOTAL NUMBER OF PRODUCTS
SELECT COUNT(*) AS total_products FROM products; 
SELECT COUNT(*) AS total_phones FROM products WHERE product_name LIKE '%phone%';


-- AVERAGE PRICE OF PRODUCTS
SELECT AVG(price) AS average_price FROM products;
SELECT AVG(price) AS average_prices FROM products WHERE category = 'Accessories' 
OR category ='Furniture' OR added_date > '2024-02-01';

-- MAXIMUM PRICE OF PRODUCTS
SELECT MAX(price) AS max_price, MIN(price) AS min_price FROM products;


--
-- STRING FUNCTIONS
--

-- GET ALL CATEGORIES IN UPPER CASE
SELECT UPPER(category) AS upper_category FROM products;


-- GET ALL CATEGORIES IN LOWER CASE
SELECT LOWER(category) AS lower_category FROM products;


-- JOIN/CONCATENATE PRODUCT NAME AND CATEGORY NAME WITH "-"
SELECT CONCAT(product_name, '-', category) AS product_details FROM products;


-- EXTRACT THE FIRST FIVE CHARACTERS FROM product_name (similar to mid in excel)
SELECT SUBSTRING(product_name, 1, 5) AS short_name FROM products;


-- COUNT LENGTH OF PRODUCTS
SELECT product_name, LENGTH(product_name) AS count_of_characters FROM products;


-- REMOVE LEADING/TRAILING SPACES
SELECT TRIM('      MONITOR   ') AS trimmed_text;
SELECT LENGTH(TRIM('      MONITOR   ')) AS trimmed_text;


-- REPLACE THE WORD "phone" WITH DEVICE
SELECT REPLACE(product_name, 'phone', 'device') AS replaced_names FROM products;


-- GET THE FIRST AND LAST 3 CHARACTERS FROM CATEGORY
SELECT LEFT(category, 3) AS first_three, RIGHT(category, 3) AS last_three FROM products;



--
-- DATE AND TIME FUNCTIONS
--


-- GET CURRENT DATE AND TIME 
SELECT NOW();


-- GET CURRENT DATE
SELECT CURRENT_DATE AS today_date;
SELECT added_date, CURRENT_DATE, (CURRENT_DATE - added_date) AS days_difference FROM products;

-- GET CURRENT TIME
SELECT CURRENT_TIME AS current_times;


-- EXTRACT YEAR MONTH AND DAY
SELECT product_name, EXTRACT(YEAR FROM added_date) AS year_added, EXTRACT(MONTH FROM added_date)
, EXTRACT(DAY FROM added_date) AS day_added FROM products;


-- CALCULATE AGE BETWEEN TWO DATES AND TIME DIFFERENCE BETWEEN TODAY AND ADDED DATE
SELECT product_name, AGE(CURRENT_DATE, added_date) AS age_since_added FROM products;


-- FORMAT DATES AS STRING (we can use MM, Mon, Month)
SELECT TO_CHAR(added_date, 'DD-Month-YYYY') AS age_since_addeds FROM products;


-- GET SPECIFIC DATE PART (0-sunday, 1-monday, ....) (we can extract dow, month, year, week, minute, ms)
SELECT product_name, added_date, DATE_PART('dow', added_date) AS day_of_week FROM products;


-- TRUNCATE added_date TO THE START OF THE MONTH (basically gives the starting of a date(month, week, day))
SELECT product_name, DATE_TRUNC('month', added_date) AS month_start FROM products;


-- ADD 6 MONTHS TO added_date (can be days, months, years)
SELECT product_name, added_date, added_date + INTERVAL '6 days' AS new_date FROM products;


-- CONVERT A STRING TO DATE
SELECT TO_DATE('28-11-2024', 'DD-MM-YYYY') AS converted_date;


--
-- CONDITIONAL FUNCTIONS
--


/* 1. CASE Function – Categorizing Based on Conditions

We will categorize products into price ranges:

Expensive if the price is greater than or equal to 50,000.
Moderate if the price is between 10,000 and 49,999.
Affordable if the price is less than 10,000.
*/


SELECT product_name, price, 
	CASE
		WHEN price >= 50000 THEN 'Expensive'
		WHEN price >= 10000 AND price <=49999 THEN 'Moderate'
		ELSE 'Affordable' 
		END AS price_category FROM products;


/*
CLASSIFY PRODUCTS BASED ON QUANTITY AVAILABLE
in_stock - IF QUANTITY > 10
limited_stock - IF QUANTITY >5 && <= 9
out_of_stock_soon - IF QUANTITY < 5
*/

SELECT product_name, quantity,
	CASE
		WHEN quantity >= 10 THEN 'In-Stock'
		WHEN quantity >= 5 AND quantity <= 9 THEN 'Limited-Stock'
		ELSE 'Out-Of-Stock-Soon'
		END AS availability FROM products;


SELECT product_name, category,
	CASE
		WHEN category LIKE 'Electronics%' THEN 'Electronics Items'
		WHEN category LIKE 'Furniture%' THEN 'Furniture Items'
		ELSE 'Other Items'
		END AS item_categories FROM products;



-- 2. COALESCE FUNCTIONS
ALTER TABLE products
ADD COLUMN discount_price NUMERIC(10,2);

SELECT * FROM products;

UPDATE products
SET discount_price = NULL WHERE product_name IN ('Laptop', 'Desk');

UPDATE products
SET discount_price = price*0.9 WHERE product_name NOT IN ('Laptop', 'Desk');


SELECT product_name,
	COALESCE(discount_price, price) AS final_price 
	FROM products;


--
-- WINDOW FUNCTIONS
--


-- ASSIGN A UNIQUE ROW NUMBER TO EACH PRODUCT WITHIN A SAME CATEGORY
SELECT product_name, category, price,
	ROW_NUMBER() OVER(PARTITION BY category ORDER BY price DESC) AS row_numbers
	FROM products;

SELECT product_name, category, price,
	DENSE_RANK() OVER (PARTITION BY category ORDER BY price DESC) AS dense_ranks
	FROM products;



SELECT product_name, category, price,
	SUM(price) OVER (ORDER BY price DESC) AS running_total
	FROM products;

SELECT product_name, category, price,
	SUM(price) OVER (PARTITION BY category ORDER BY price DESC) AS running_total
	FROM products;