create table zepto (
sku_id serial primary key ,
category varchar(150),
name varchar(100) not null ,
mrp numeric(8,2),
discountPrecent Numeric (5,2),
availableQuantity int ,
discountedSellingPrice NUmeric(8,2),
weightInGms int,
outOfStock Boolean,
quantity int 
); 

-- exploring  data 

-- count rows 
select
count(*)
from zepto; 

-- sample value  
select
*
from zepto
limit 10 ;

-- null values 

select
*
from zepto 
where name is null 
or  category is null 
or mrp is null 
or discountprecent is null 
or availablequantity is null 
or discountedSellingPrice is null 
or weightInGms is null 
or outOfStock is null 
or quantity is null ;  -- we dont have null  values 

-- all category in table

select distinct 
category 
from zepto ;

--  product instock  vs product outofstock 
select
outofstock,
count(*)
from zepto 
group by outofstock ;


-- product name multipletime 

select
	name,
	count (sku_id)
from zepto 
group by name 
having count(sku_id) > 2 
order by  count(sku_id) desc ;




-- Data Cleaning  
-- products where price = 0 

select
*
from zepto 
where mrp  = 0 ;  --  we have 1 product with  0 price  we should update price or delete row  

delete from zepto 
where sku_id = 3607 ;-- here we deleted that row 
-- or we can write 

delete from zepto 
where mrp = 0; 

-- out data  is in paise convert that into rupees  

update zepto
set mrp = mrp / 100.0,
	discountedsellingprice= discountedsellingprice /100.0 ;

select 
mrp,
discountedsellingprice 
from zepto ;
























