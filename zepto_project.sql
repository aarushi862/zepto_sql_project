drop table if exists zepto;
Create table zepto(
sku_id SERIAL PRIMARY KEY,
category varchar(120),
name varchar(100) NOT NULL,
price NUMERIC(8,2),
discountpercent NUMERIC(5,2),
availablequantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
)
TRUNCATE TABLE zepto RESTART IDENTITY;

-- sample data

select * from zepto
limit 10;

-- count of rows of table

select count(*) from zepto;

-- null values

select * from zepto
where name is null
or
category is null
or
price is null
or
discountpercent is null
or
availablequantity is null
or
discountedSellingPrice is null
or
weightInGms is null
or
outOfStock is null
or
quantity is null;

-- diffrent product category
select distinct category,count(*) AS total_products
from zepto
group by category
order by total_products desc;

-- products in stock and out of stock
select outOfStock , count(*) 
from zepto
group by outOfStock ;

-- product name present multiple times
select name,count(sku_id) as total
from zepto
group by name
having count(sku_id)>1
order by total desc;

-- data cleaning
-- products with price = 0
select * from zepto
where price=0

Delete from zepto
where price=0;

-- convert paise to rupees
UPDATE zepto
SET price=price/100.0,
discountedSellingPrice=discountedSellingPrice/100.0;

select price,discountedSellingPrice from zepto

-- Business Insights
-- Found top 10 best-value products based on discount percentage
select DISTINCT name,price,discountpercent from zepto
order by discountpercent desc
limit 10;

-- Identified high-MRP products that are currently out of stock
select distinct name,price
from zepto
where outOfStock= True
order by price desc
limit 2;

-- Estimated potential revenue for each product category

select distinct category,
SUM(discountedSellingPrice * availablequantity) as total_revenue
from zepto
group by category
order by total_revenue desc

-- Filtered expensive products (MRP > ₹500) with minimal discount

select distinct name,price,discountpercent
from zepto
where price>500 and discountpercent<10
order by discountpercent desc;

-- Ranked top 5 categories offering highest average discounts
select distinct category,ROUND(avg(discountpercent),2) as average_discount
from zepto
group by category
order by average_discount desc
limit 5;

-- Calculated price per gram to identify value-for-money products

select distinct name,weightInGms,discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGms,2) AS price_per_gram
from zepto
WHERE weightInGms>=100
ORDER BY price_per_gram

-- Grouped products based on weight into Low, Medium, and Bulk categories
select distinct name , weightInGms,
case WHEN weightInGms<1000 then 'low'
     WHEN weightInGms<5000 then 'medium'
	 else 'bulk'
	 end as weight_category
from zepto

-- Measured total inventory weight per product category
select distinct category,sum(weightingms*availablequantity)
from zepto
group by category














