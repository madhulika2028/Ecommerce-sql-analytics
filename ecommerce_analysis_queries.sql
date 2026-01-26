select * from customers;
select * from products;
select * from orders;
select * from order_items;
select * from payments;

-- total number of customers
select count(*) as total_customers
from customers;

-- total orders
select count(*) as total_orders
from orders;

-- Count how many orders were Delivered vs Cancelled
select order_status, count(*) as total_orders
from orders
group by order_status;

-- Identify the number of customers in each city, and sort the cities with the most customers first
select city,count(*) as customer_count
from customers
group by city
order by customer_count desc;

-- Calculate the total revenue generated from completed payments
select sum(amount) as total_revenue
from payments
where payment_status='Completed';

-- Calculate the total revenue for each product category for delivered orders. Sort the results from highest to lowest revenue
select p.category, sum(oi.quantity * p.price) as category_rev
from order_items oi
join products p on oi.product_id = p.product_id
join orders o on oi.order_id = o.order_id
where order_status = 'Delivered'
group by p.category
order by category_rev desc;

-- Find the top 5 products with the highest number of units sold, considering only delivered orders
select p.product_name, sum(oi.quantity) as total_units_sold
from order_items oi
join products p on oi.product_id = p.product_id
join orders o on oi.order_id = o.order_id
where o.order_status = 'Delivered'
group by product_name
order by total_units_sold desc
limit 5;

-- Show monthly sales revenue trend for completed payments
select date_format(o.order_date, '%Y-%m') as month, sum(p.amount) as revenue
from orders o
join payments p on o.order_id = p.order_id
where p.payment_status = 'Completed'
group by month
order by month desc;

-- Identify customers who placed more than 1 order and count their total orders
select c.name, count(o.order_id) as total_orders
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id
having total_orders > 1
order by total_orders desc;

-- Calculate the average order value across all completed payments
select avg(amount) as avg_amount
from payments
where payment_status = 'Completed';

-- Find which payment mode is most frequently used for completed payments
select payment_mode, count(payment_mode) as usage_count
from payments
where payment_status = 'Completed'
group by payment_mode
order by usage_count desc;

-- Identify products where stock is less than 30, sorted by stock ascending
select product_id, product_name , stock
from products
where stock < 30
order by stock asc;

-- Calculate the percentage of orders that were cancelled
select
round(
(count(case when order_status = 'Cancelled' then 1 end) * 100.0)
/ count(*), 2) as cancellation_rate_percent
from orders;

-- Identify customers who have never placed an order
select c.customer_id , c.name
from customers c
left join orders o
on c.customer_id = o.customer_id
where o.order_id is null;

-- Find the day that generated the highest total revenue from completed payments
select o.order_date, sum(p.amount) as daily_revenue
from orders o
join payments p
on o.order_id = p.order_id
where payment_status = 'Completed'
group by o.order_date
order by daily_revenue desc
limit 1;

-- total quantity sold for each category
select p.category,
sum(oi.quantity) as total_quan_sold
from products p
join order_items oi
on p.product_id = oi.product_id
group by p.category;

-- products that were never ordered
select p.product_name
from products p
left join order_items oi
on p.product_id = oi.product_id
where oi.order_item_id is null;

-- orders with pending payments
select o.order_id, o.customer_id,
coalesce(p.payment_status, 'pending') as payment_status
from orders o
left join payments p on o.order_id = p.order_id
where p.payment_status is null or p.payment_status = 'Failed';

-- Top-selling product
select p.product_name, sum(oi.quantity) as total_units
from products p
join order_items oi on p.product_id = oi.product_id
group by product_name
order by total_units desc
limit 1;

-- Most profitable customers by revenue per order
select c.customer_id, c.name, avg(p.amount) as avg_order_value
from customers c
join orders o on c.customer_id=o.customer_id
join payments p on o.order_id=p.order_id
where p.payment_status='Completed'
group by c.customer_id, c.name
order by avg_order_value desc
limit 5;

-- top 3 customers by revenue
select c.name,
sum(oi.quantity*p.price) as total_revenue
from customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by name
order by total_revenue desc
limit 3;

-- Revenue per city
select c.city, sum(p.amount) as revenue
from customers c
join orders o on c.customer_id=o.customer_id
join payments p on o.order_id=p.order_id
where p.payment_status='Completed'
group by c.city
order by revenue desc;
