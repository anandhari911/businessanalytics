create database sale1;
use sale1;
create table sales11
(
   order_id text,
   order_date text,
   customer_id text,
   customer_name text,
   segment text,
   region text,
   city text,
   product text,
   category text,
   quantity int,
   unit_price int,
   discount decimal(10,2),
   sales int,
   shipping_cost int,
   profit decimal(10,1),
   payment_mode text,
   order_status text
);
select sum(sales) as total_sales,sum(profit) as total_profit from sales11 where order_status='Delivered';
select category,sum(sales) as total_sales from sales11 group by category;
select region,sum(sales) as total_sales from sales11 group by region;
select product,sum(sales) as total_sales from sales11 group by product order by total_sales limit 5;

