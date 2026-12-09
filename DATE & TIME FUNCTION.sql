SELECT * FROM products;

-- 1.Now( ) - Get Current Date and Time
SELECT NOW() AS CURRENTDATE_TIME;

-- 2.Current_Date( )- Get Current Date
SELECT CURRENT_DATE AS TODAY_DATE;

SELECT added_date, (CURRENT_DATE-added_date) AS DAYS_DIFFERENCE
FROM PRODUCTS;

SELECT added_date, current_date, (CURRENT_DATE-added_date) AS DAYS_DIFFERENCE
FROM PRODUCTS;

-- 3.Extract the year , month , and day from the added date column.
SELECT product_name,
      EXTRACT (YEAR FROM ADDED_DATE) AS YEAR_ADDED,
	        EXTRACT (MONTH FROM ADDED_DATE) AS MONTH_ADDED,
			      EXTRACT (DAY FROM ADDED_DATE) AS DAY_ADDED
				  
FROM PRODUCTS;


SELECT product_name,category,
      EXTRACT (YEAR FROM ADDED_DATE) AS YEAR_ADDED,
	        EXTRACT (MONTH FROM ADDED_DATE) AS MONTH_ADDED,
			      EXTRACT (DAY FROM ADDED_DATE) AS DAY_ADDED
				  
FROM PRODUCTS;

-- 4.AGE() - Calculate Age Between dates
-- Calculate the time difference between added_date and today's date.

SELECT product_name,
   AGE(CURRENT_DATE, added_date) AS Age_added
 FROM products;

-- 5. TO_CHAR() -Format Dates as Strings
-- Format added date in a custom format (DD-Mon-YYYY). 

SELECT product_name,
   TO_CHAR(added_date,'DD-Mon-YYYY') AS Age_added
 FROM products;

-- 6. DATE_PART - Get Specific Date Part
-- EXTRACT THE DAY OF THE WEEK FROM ADDED_DATE.

SELECT product_name,added_date,
        DATE_PART ('DOW',added_date) AS day_of_week
		FROM products;

SELECT product_name,added_date,
        DATE_PART ('MONTH',added_date) AS day_of_MONTH
		FROM products;


SELECT product_name,added_date,
        DATE_PART ('YEAR',added_date) AS day_of_YEAR
		FROM products;

-- 7. DATE TRUN - TRUNCATE DATE TO PRECISION
-- TRUNCATE ADDED_DATE TO THE START OF THE MONTH.

SELECT product_name,added_date,
      DATE_TRUNC ('month', added_date) AS Month_start
FROM products;

SELECT product_name,added_date,
      DATE_TRUNC ('week', added_date) AS WEEK_start,
	    DATE_PART ('ISODOW',added_date) AS day_of_week
FROM products;

--8. INTERVAL - Add or Subtract Time Intervals
-- Add 6 months to the addeddate.
SELECT product_name,added_date,
      added_date, INTERVAL '6 DAYS' AS newdate
	  FROM products;

SELECT product_name,added_date,
      INTERVAL '6 MONTH' AS new_date
	  FROM products;

-- 9.CURRENT_TIME -Get Current Time
-- Retrieve only the current time.
SELECT CURRENT_TIME AS Current_time;


-- 10. To_Date - Convert String to Date
-- Convert a string to a date format.

SELECT TO_DATE ('28-11-2024','DD-MM-YYYY') AS convert_date;
SELECT TO_DATE ('2024-11-24','YYYY-MM-DD') AS convert_date;
