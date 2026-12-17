use tata1mg_db;

# total orders , delivered orders , revenue and avg order value of oct 2026

SELECT COUNT(order_id) as total_orders_oct from orders
 where year(order_datetime) =2026 AND MONTH(order_datetime) = 10 ;

SELECT COUNT(order_id) as delivered_order from orders
 where order_status = 'Delivered' AND year(order_datetime) =2026 AND MONTH(order_datetime) = 10 ;    

SELECT sum(order_value) as revenue_oct from  orders where order_status = 'Delivered' 
and year(order_datetime) = 2026 
and month(order_datetime) = 10; 

SELECT
ROUND(AVG(CASE WHEN order_status='Delivered' THEN order_value END),2) 
from
orders
where YEAR(order_datetime) = 2026 and MONTH(order_datetime) = 10;


# top 10 cities by total orders , percentage share of these cities to total order

SELECT cities.city_name , COUNT(order_id) as tot_ord ,
CONCAT (ROUND((count(order_id)/(select count(order_id) from orders))* 100,2) , "%") as "% share"
from cities join customers
on cities.city_id = customers.city_id
join orders
on customers.customer_id = orders.customer_id
group by cities.city_name
order by tot_ord desc
limit 10 ;

# FOR EACH EXPRESS CITY FIND THE % OF EXPRESS ORDERS DELIVERED AFTER 60 MIN

with cte1 as (SELECT cities.city_name , timestampdiff(minute , orders.order_datetime , orders.delivered_datetime) as minutes_taken 
from cities join
customers 
using(city_id)
join orders
using(customer_id)
where orders.delivery_type = "Express"
AND orders.delivered_datetime IS NOT NULL)

select city_name, count(minutes_taken) as express_orders ,ROUND((sum(minutes_taken >60) / count(minutes_taken))*100,2) AS percent_of_late_express_orders from cte1
group by city_name
order by percent_of_late_express_orders desc ;

# Compare fever & cold sales in sep-oct 2026 with sep-oct 2025 by region , YOY growth 

select * from products; 
select  * from order_items ;
select * from orders;
select * from cities;

with cte1 as (SELECT cities.region , (order_items.quantity*order_items.unit_price) as sales , orders.order_datetime
from cities join customers
using (city_id)
join orders
using(customer_id)
join order_items
using(order_id)
join products
using(product_id)
where products.category = "Fever & Cold" 
and order_items.item_status ="fulfilled"
and orders.order_status = "Delivered"
),

cte2025 as (select region , sum(sales) as sales_25 from cte1 where order_datetime>= "2025-09-1" and order_datetime < "2025-11-1"
group by region),

cte2026 as (select region , sum(sales) as sales_26 from cte1 where order_datetime>= "2026-09-1" and order_datetime < "2026-11-1"
group by region)

SELECT cte2025.region ,cte2025.sales_25 , cte2026.sales_26 ,ROUND(((cte2026.sales_26 - cte2025.sales_25)/ cte2025.sales_25)*100,2) AS YOY 
from cte2025 join cte2026 using(region)
Order by YOY desc;



