# Questions_1: Retrieve the total number of orders placed
USE pizzahut
SELECT COUNT(order_details_id) as total_number_of_orders_placed
FROM pizzahut.order_details;

# Questions_2: Calculate the total revenue generated from pizza sales
USE pizzahut;
SELECT 
	ROUND(SUM(od.quantity * p.price)) AS total_revenue
FROM order_details od
JOIN pizzas p
	ON od.pizza_id = p.pizza_id;
    
# Questions_3: Identify the highest-priced pizza
SELECT * FROM pizzas;
SELECT pizza_id AS highest_priced_pizza
FROM pizzas
ORDER BY price DESC
LIMIT 1;

# Questions_4: Identify the most common pizza size ordered
select 
	p.size,
    sum(od.quantity) as total_ordered
from order_details od
join pizzas p
	on od.pizza_id = p.pizza_id
group by p.size
order by total_ordered desc
limit 1;

# Question_5: List the top 5 most ordered pizza types along with their quantities
select 
	p.size,
    sum(od.quantity) as total_ordered
from order_details od
join pizzas p
	on od.pizza_id = p.pizza_id
group by p.size
order by total_ordered desc
limit 5;

# Question_6: Join the necessary tables to find the total quantity of each pizza category ordered
SELECT 
    pt.category,
    SUM(od.quantity) AS total_quantity
FROM order_details od
JOIN pizzas p 
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category;


#Question_7:Determine the distribution of orders by hour of the day.
SELECT 
    HOUR(time) AS order_hour,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_hour
ORDER BY order_hour;


