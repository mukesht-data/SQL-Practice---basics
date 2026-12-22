select * from flikart_db;

--  string 
select upper(name) as uppername from flikart_db;

select lower(name) as lowername from flikart_db;

select length(sku_code) as lengthpr from flikart_db;

select substring(sku_code ,1,3) as lengthpr from flikart_db;

alter table  flikart_db
rename  to flipkart;

-- Case use 
select * from flipkart;

select name, price,
 case 
   when price >=1000 then 'Expensive'
   when price  between 500 and 999 then 'Moderate'
  else 'cheap'
  End as price_tag 
  from flipkart;

alter table flipkart
add column price_tag text ;

update flipkart 
set price_tag =
case 
  when price >1000 then 'Expensive'
  when price between 500 and 1000 then 'Moderate'
 else 'cheap'
 end; 

 
-- Highlight stock status 
 select name, stock_quantity,
 case
    when stock_quantity >100 then 'High Stock'
	when stock_quantity between 30 and 100 then 'Medium stock'
else 'Low Stock'
end as Stock_Level
from flipkart;

-- show case a new column to with in stock and out of stock
select name,
 case 
     when is_available then 'In Stock'
	 else 'Out Of Stock'
	 end as Availability_stock
	 from flipkart;


