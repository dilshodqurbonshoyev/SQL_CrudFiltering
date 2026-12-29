//lesson1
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


//lesson2



--2.1
select * from products where product_name like 'Ch%';

--2.2--
SELECT FROM PRODUCTS WHERE product_name LIKE 	'%s';

--2.3--
select from products where product_name like '%on%';

--2.4--
select from products where product_name like 'Ch___';

--2.5--
select from customers where country in ('Germany', 'France', 'Brazil');

--2.6--
select from products where unit_price between 10 and 30;

--2.7--
select sum(units_in_stock) as total_units from products;

--2.8--
select avg(unit_price) as avg_price from products;

--2.9--
select count(*) as total_rows from products;

--2.10--
select  min (unit_price) as min_price, max (unit_price) as max_price from products ;

--2.11- 
select * from customers where country not in ('Germany', 'France');

--2.12--
select * from products where unit_price not between 10 and 30;

--2.13--
select * from products where 	product_name not like 'Ch%';

--2.14--
select * from products where 	product_name ilike 'chai%';

--2.15--
select order_id, customer_id, order_date from orders
where  order_date >= DATE '1997-01-01'
  AND order_date <  DATE '1998-01-01';

--2.16--
select * from products
where unit_price > any (
    select unit_price from products
    where category_id = 1 and unit_price is not null);

--2.17--
select * from products
where unit_price > all (
    select unit_price from products
    where category_id = 1 and unit_price is not null);

--2.18--
select c.customer_id, c.company_name
from customers c
where exists (
    select 1 from orders o
    where o.customer_id = c.customer_id);

--2.19--
select c.customer_id, c.company_name
from customers c
where not exists (
    select 1 from orders o where o.customer_id = c.customer_id);

-- 2.20--
select * from products
where unit_price is not null
order by unit_price, product_id
limit  10 offset 5;
