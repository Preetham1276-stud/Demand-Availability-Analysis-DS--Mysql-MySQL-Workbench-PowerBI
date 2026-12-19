use prod_envv;

SELECT * FROM prod_envv.`prod+env+inventory+dataset`;

select distinct 'Order Date (DD/MM/YYYY)' from prod_envv.`prod+env+inventory+dataset` where 'Order Date (DD/MM/YYYY)' is null or 'Order Date (DD/MM/YYYY)' = '';

SELECT DISTINCT `Product ID`
FROM prod_envv.`prod+env+inventory+dataset`
ORDER BY `Product ID` ASC;

-- as in products table there are only 20 distinct prod id's but in prod+env we have 22 prod id --
-- Hence updating prod id 21 = prod id 7 and prod id 22 = prod id 11 -- 

update prod_envv.`prod+env+inventory+dataset` set `Product ID` = 7 where `Product ID` = 21;
update prod_envv.`prod+env+inventory+dataset` set `Product ID` = 11 where `Product ID` = 22;

select distinct `Product ID` 
from prod_envv.`prod+env+inventory+dataset` ORDER BY `Product ID`  ASC; 

select distinct `Availability`
from prod_envv.`prod+env+inventory+dataset` ORDER BY `Availability`  ASC;

select distinct `Demand`
from prod_envv.`prod+env+inventory+dataset` ORDER BY `Demand`  ASC;

Create table Combined_Table as 
select  
 a.`Order Date (DD/MM/YYYY)` as `Order_Date_DD_MM_YYYY`,
 a.`Product ID` as `product_id`,
 a.`Availability`,
 a.`Demand`,
 b.`Product Name`as `product_name`, 
 b.`Unit Price ($)` as `unit_price`
from prod_envv.`prod+env+inventory+dataset` as a left join prod_envv.`products` as b
on a.`Product ID`=b.`Product ID`


select * from prod_envv.`Combined_Table`;
