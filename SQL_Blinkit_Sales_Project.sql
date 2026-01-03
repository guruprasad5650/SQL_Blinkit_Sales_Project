create database blinkitdb;
use blinkitdb;

create table blinkit(
item_fat_content varchar(10),
item_identifiear varchar(10),
item_type varchar(255),
out_estblishmnet_year year,
outlet_identifiear varchar(255),
outlet_location_type varchar(255),
outlet_size varchar(50),
outlet_type varchar(50),
item_visibility float,
item_weight text,
sales float,
rating float);

select * from blinkit;
SET SQL_SAFE_UPDATES = 0;


update blinkit set item_fat_content=
case
when item_fat_content in ('LF','low fat') then 'Low Fat'
when item_fat_content = 'reg' then 'Regular'
else item_fat_content
end;

select distinct(item_fat_content) from blinkit;


select cast(sum(sales) / 1000000 as decimal(10,2)) as total_sales_Millions from blinkit
where out_estblishmnet_year = 2022;

select cast(avg(sales)  as decimal(10,2)) as average_sales from blinkit
where out_estblishmnet_year = 2022;

select count(*) as No_of_items from blinkit
where out_estblishmnet_year = 2022;

select cast(avg(rating) as decimal(10,2)) avg_rating from blinkit;

select item_fat_content,cast(sum(sales) / 1000  as decimal(10,2)) as total_sales_thousands,
                        cast(avg(sales)  as decimal(10,2)) as average_sales,
						count(*) as No_of_items,
						cast(avg(rating) as decimal(10,2)) avg_rating 
from blinkit
group by item_fat_content
order by total_sales_thousands desc;


select item_type,cast(sum(sales)  as decimal(10,2)) as total_sales,
                        cast(avg(sales)  as decimal(10,2)) as average_sales,
						count(*) as No_of_items,
						cast(avg(rating) as decimal(10,2)) avg_rating 
from blinkit
group by item_type
order by total_sales desc
limit 5;


SELECT Outlet_Location_Type,
       SUM(CASE WHEN Item_Fat_Content = 'Low Fat' THEN Sales ELSE 0 END) AS Low_Fat,
       SUM(CASE WHEN Item_Fat_Content = 'Regular' THEN Sales ELSE 0 END) AS Regular
FROM blinkit
GROUP BY Outlet_Location_Type
ORDER BY Outlet_Location_Type;


select out_estblishmnet_year, cast(sum(sales)  as decimal(10,2)) as total_sales,
                              cast(avg(sales)  as decimal(10,2)) as average_sales,
							   count(*) as No_of_items,
							   cast(avg(rating) as decimal(10,2)) avg_rating
from blinkit
group by out_estblishmnet_year
order by out_estblishmnet_year;


select outlet_size,
                  cast(sum(sales) as decimal(10,2)) as total_sales,
				  CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
from blinkit
group by outlet_size
order by total_sales desc;

select outlet_location_type, cast(sum(sales)  as decimal(10,2)) as total_sales,
							 CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage,
							 cast(avg(sales)  as decimal(10,2)) as average_sales,
							 count(*) as No_of_items,
							 cast(avg(rating) as decimal(10,2)) avg_rating
from blinkit
group by outlet_location_type
order by total_sales;


select outlet_type, cast(sum(sales)  as decimal(10,2)) as total_sales,
							 CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage,
							 cast(avg(sales)  as decimal(10,2)) as average_sales,
							 count(*) as No_of_items,
							 cast(avg(rating) as decimal(10,2)) avg_rating
from blinkit
group by outlet_type
order by total_sales;

