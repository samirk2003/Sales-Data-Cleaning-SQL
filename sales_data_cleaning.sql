CREATE DATABASE sql_cleaning_project;

USE sql_cleaning_project;

SELECT *
FROM sales;

CREATE TABLE sales_clean
LIKE sales;

INSERT INTO sales_clean
SELECT *
FROM sales;

SELECT *
FROM sales_clean;


SELECT COUNT(*)
FROM sales;

SELECT COUNT(*)
FROM sales_clean;


-- FIND DUPLICATE ROWS --

SELECT *,
ROW_NUMBER() OVER(
PARTITION BY 
customer_id, customer_name, city, category, quantity, sale_Date, total_sale
) AS ROW_NUM
FROM sales_clean;

CREATE TABLE sales_clean2 AS
SELECT *,
		ROW_NUMBER() OVER(
        PARTITION BY
        customer_id, customer_name, city, category, quantity, sale_date, total_sale ) AS row_num
FROM sales_clean;

SELECT *
FROM sales_clean2
WHERE row_num > 1;

DELETE
FROM sales_clean2
WHERE row_num > 1;

SELECT COUNT(*)
FROM sales_clean2;

-- 2. REMOVE EXTRA SPACE --

SELECT customer_name
FROM sales_clean2
WHERE customer_name <> TRIM(customer_name);

UPDATE sales_clean2
SET customer_name = TRIM(customer_name);

SELECT customer_name
FROM sales_clean2
WHERE customer_name <> TRIM(customer_name);

SELECT city
FROM sales_Clean2
WHERE city <> TRIM(city);

UPDATE sales_clean2
SET city = TRIM(city);

SELECT city
FROM sales_Clean2
WHERE city <> TRIM(city);

SELECT category
FROM sales_clean2
WHERE category <> TRIM(category);

UPDATE sales_clean2
SET category = TRIM(category);

SELECT category
FROM sales_clean2
WHERE category <> TRIM(category);

-- Replace blank value with NULL --

SELECT *
FROM sales_Clean2
WHERE customer_name = '';



SELECT *
FROM sales_clean2
WHERE city = '';

UPDATE sales_clean2
SET city = null
WHERE city = '';

SELECT *
FROM sales_clean2
WHERE city = '';

SELECT *
FROM sales_clean2
WHERE category = '';

UPDATE sales_clean2
SET category = NULL
WHERE category = '';

SELECT *
FROM sales_clean2
WHERE category IS NULL;

-- 4. HANDLE NULL VALUE --

SELECT *
FROM sales_clean2
WHERE customer_name IS NULL;

SELECT *
FROM sales_clean2
WHERE city IS NULL;

SELECT *
FROM sales_clean2
WHERE category IS NULL;

SELECT *
FROM sales_clean2
WHERE quantity IS NULL;

SELECT *
FROM sales_clean2
WHERE sale_date IS NULL;

SELECT *
FROM sales_clean2
WHERE total_sale IS NULL;

-- 5. STANDARDISE NAME --

SELECT DISTINCT city
FROM sales_Clean2
ORDER BY city;

SELECT DISTINCT category
FROM sales_Clean2
ORDER BY category;

UPDATE sales_clean2
SET category = "Electronics"
WHERE category = "electroncs";

SELECT DISTINCT category
FROM sales_Clean2
ORDER BY category;

UPDATE sales_clean2
SET category = "Electronics"
WHERE category = "Electronic";

SELECT DISTINCT category
FROM sales_Clean2
ORDER BY category;

-- 6. Fix spelling Mistakes --

SELECT DISTINCT customer_name
FROM sales_clean2
ORDER BY customer_name;

SELECT DISTINCT city
FROM sales_clean2
ORDER BY city;

SELECT DISTINCT category
FROM sales_clean2
ORDER BY category;

-- FIX DATE FORMAT --

SELECT DISTINCT sale_date
FROM sales_clean2
ORDER BY sale_date;


SELECT *
FROM sales_clean2
WHERE sale_date LIKE '%/%'
	OR sale_date LIKE '%-%-%-%';
    
SELECT *
FROM sales_Clean2
WHERE sale_date = '03-20-2024';

UPDATE sales_clean2
SET sale_date = DATE_FORMAT(
    STR_TO_DATE(sale_date, '%d/%m/%Y'),
    '%Y-%m-%d'
)
WHERE sale_date = '15/03/2024';

UPDATE sales_clean2
SET sale_date = DATE_FORMAT(
    STR_TO_DATE(sale_date, '%m-%d-%Y'),
    '%Y-%m-%d'
)
WHERE sale_date = '03-20-2024';

SELECT DISTINCT sale_Date
FROM sales_clean2
ORDER BY sale_date;



