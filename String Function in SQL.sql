select * from products;
-- String Function in SQL querry
-- get all the categories in Uppercase ( )

SELECT UPPER(category) AS CategoryCapital
from products;

-- get all the categories in LOWERcase

SELECT lower(category) AS CategoryCapital
from products;

-- Join Product name and category text with hypen.
SELECT CONCAT(PRODUCT_NAME,'-',CATEGORY ) AS PRODUCT_DETAILS
FROM PRODUCTS;

-- EXTRACT THE FIRST 5 CHARACTERS FROM PRODUCT_NAME
SELECT SUBSTRING (PRODUCT_NAME,1,5) AS SHORT_NAME
FROM PRODUCTS;

-- COUNT LENGTH 
SELECT product_name, LENGTH (PRODUCT_NAME) AS COUNT_OF_CHAR
FROM PRODUCTS;

SELECT product_name, LENGTH (PRODUCT_NAME)
FROM PRODUCTS;

SELECT LENGTH ('Monitor    ') AS Trimmed_Text;

-- Remove leading and trailing spaces from string
SELECT TRIM ('Monitor    ')AS Trimmed_Text;

SELECT LENGTH(TRIM ('Monitor    ')) AS Trimmed_Text;

-- REPLACE THE WORD 'PHONE' WITH 'DEVICE'IN PRODUCT_NAMES
SELECT REPLACE (product_name,'phone','device') AS updated
FROM products;

 -- Get the first 3 characters from category
SELECT LEFT (category, 3) AS Category_Capital
FROM products;

SELECT RIGHT (category, 3) AS Category_Capital
FROM products;

