-- BUSINESS QUESTIONS 

-- 1 Find the top 10 best-value products based on the discount percentage.

select distinct
name,
discountprecent
from zepto 
order by discountprecent desc 
limit 10 ; 

--  2 What are the Products with High MRP but Out of Stock 

select  distinct 
mrp,
outofstock
from zepto
where outofstock = 'true' and mrp > 300 
order by mrp desc ;

-- 3 Calculate Estimated Revenue for each category

select
*
from zepto ;

select
sum(discountedsellingprice * availablequantity )  as Revenue ,
category
from zepto 
group by  category 
order by revenue desc ;

-- 4 Find all products where MRP is greater than 500 and discount is less than 15%

select distinct 
name
from  zepto 
where mrp >= 500 and discountprecent < 10 ; 

-- 5 Identify the top 5 categories offering the highest average discount percentage.

select
category,
round(avg(discountprecent),2) as high_avg
from zepto
group by category 
order by avg(discountprecent) desc 
limit 5 ;


-- 6 Find the price per gram for products above 100gm and sort by best value.

select distinct
name,
weightingms ,
discountedsellingprice,
round((discountedsellingprice / weightingms ),2) as price_pre_gm 
from zepto
where weightingms >= 100 
order by price_pre_gm ;

-- 7 Group the products into categories like Low, Medium, Bulk. 

select distinct 
name,
weightingms,
case 
	when weightingms <= 1000  then 'low'
	when weightingms <= 7000  then 'meidum'
	else 'bulk'
end  as weight_category
from zepto ;

-- 8 . What is the Total Inventory  weight pre category 

select distinct 
category, 
sum(weightingms * availablequantity) as weight_category
from zepto 
group by category 
order by weight_category ;

