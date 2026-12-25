--1-- 
select * from products;

--2--
select distinct country from customers;

--3--
select product_name	as "ProductName", unit_price as "Price" from products;

--4--
select product_name, unit_price 
from products 
where unit_price > 20;

--5--
select * from products
where units_in_stock <=10;

--6--
select * from products
where unit_price is null;

--7--
select * from products
order by product_name asc;

--8--
select * from products
order by unit_price desc nulls last, product_name asc;

--9--
select * from customers 	
where country = 'Germany';

--10-- 
select product_name, unit_price 
from products order by unit_price asc 
limit 5 ;

--11--
select * from products
where unit_price > 20 and units_in_stock > 10;

--12--
select company_name, country 
from customers where country = 'Germany' or country = 'France';

--13--
select * from customers 
where not country = 'Germany';

--14--
select product_name, unit_price 
from products
WHERE unit_price > 10 AND unit_price < 50;

--15--
select * from products 
where unit_price > 25 and 	units_in_stock > 0 
order by unit_price desc;

--16--
select * from products 
where (unit_price between 10 and 40) or (units_in_stock > 50) 
order by unit_price, product_name;

--17-- 
SELECT *
FROM customers
WHERE country IS NOT NULL
  AND NOT country = 'Germany';

--18--
select product_name as "ProductName", unit_price as "Price"
from products 
where unit_price > 20 and units_in_stock > 0 AND discontinued = 0
ORDER BY unit_price DESC
LIMIT 10;

--19--
SELECT company_name, country
FROM customers
WHERE (country = 'Germany' OR country = 'France' OR country = 'Brazil')
ORDER BY country, company_name
LIMIT 12;

--20--
SELECT product_name, units_in_stock, discontinued
FROM products
WHERE (units_in_stock > 100) OR (discontinued = 1);