SELECT * FROM PRODUCTS;
 
/* 1. CASE Function - Categorizing Based on condition 
we will categorize products into price ranges;

Expensive if the price is greather than or equal to 50000.
Moderate if the price is between 10000 and 49999.
Afforadable if the price is less than 10000.*/

SELECT product_name,price,
     CASE	  
	 WHEN price >=50000 THEN 'Expensive'
	 WHEN price >=10000 AND price<=49999 THEN 'Moderate'
	 ELSE 'Affordable'
END AS price_category
FROM products;

/* 2. CASE with AND &OR - Stock Status
we will classify products based on quantity available:

In stock if quantity is 10 or more ,
Limited Stock if quantity is between 5 and 9,
Out Of Stock Soon if quantity is less than 5.*/


SELECT product_name,quantity,
     CASE	  
	 WHEN quantity>=10 THEN 'IN Stock'
	 WHEN quantity >=6 AND quantity <=9 THEN 'Limited Stock'
	 ELSE 'Out Of Stock Soon'
END AS stock_status
FROM products;

SELECT product_name,quantity,
     CASE	  
	 WHEN quantity>=10 THEN 'IN Stock'
	 WHEN quantity BETWEEN 6 AND 9 THEN 'Limited Stock'
	 ELSE 'Out Of Stock Soon'
END AS stock_status
FROM products;


/*CASE with like OPERATOR - classification
Check if the category name containd 'Electronics Item' or 'Furinture' or 'Accessory Item' using Like*/

SELECT product_name, Category,
     CASE
	 WHEN category LIKE 'Electronics%' THEN 'Electronic Item'
	 WHEN category LIKE 'Accessories%' THEN 'Accessory Item'
	ELSE 'Furinture Item'
  END AS category_type
FROM products;



SELECT * FROM PRODUCTS;
ALTER TABLE products
ADD COLUMN discount_price NUMERIC(10,2);


UPDATE products 
SET discount_price = price*0.9
WHERE product_name NOT IN('Laptop','Desk');


SELECT product_name,price, discount_price
FROM products;


SELECT product_name,PRICE,
      COALESCE (discount_price,price) AS Final_price
FROM products;
      




















