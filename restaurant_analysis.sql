SELECT *
FROM menu_items;

## OBJECTIVE 1
-- Total number of items in the menu
SELECT COUNT(DISTINCT item_name) AS total_number_of_items
FROM menu_items;

-- What is the least and most expensive item
(
SELECT item_name , price 
FROM menu_items
WHERE price = (SELECT MAX(price) FROM menu_items)
)
UNION
(
SELECT item_name , price 
FROM menu_items
WHERE price = (SELECT MIN(price) FROM menu_items)

);

-- In each food category what's the max and min items

SELECT category, MAX(price) AS max_price 
FROM menu_items
GROUP BY category;

SELECT category, MIN(price) AS max_price 
FROM menu_items
GROUP BY category;

-- As a final step we will explore how many dishes are there for each category and the average price
SELECT category,
COUNT(item_name) AS number_items_per_category,
ROUND(AVG(price),2) AS avg_price_per_category
FROM menu_items
GROUP BY category;

## OBJECTIVE 2


-- Showing the date range
SET SQL_SAFE_UPDATES = 0;
UPDATE order_details 
SET order_date = STR_TO_DATE(order_date, '%m/%d/%Y');

SELECT *
FROM order_details;

SELECT MIN(DATE(order_date)) AS min_date, MAX(DATE(order_date)) AS max_date
FROM order_details;

-- How many orders were made
SELECT COUNT(DISTINCT order_id) AS orders_count
FROM order_details;

-- How many items were ordered 
SELECT COUNT(*) AS items_count
FROM  order_details;

-- Orders with the highest number of items
SELECT order_id, COUNT(item_id) AS items_per_order
FROM order_details
GROUP BY order_id
ORDER BY items_per_order DESC;

-- How many orders with number of items greather than 12
# We can use the previous query as CTE 
WITH orders_table AS (
SELECT order_id, COUNT(item_id) AS items_per_order
FROM order_details
GROUP BY order_id
ORDER BY items_per_order DESC
)
SELECT COUNT(order_id) AS number_orders_greater_12
FROM orders_table
WHERE items_per_order > 12;

## OBJECTIVE 3
-- Customer Behaviour Analysis

SELECT item_name AS most_ordered,COUNT(item_id) AS items_count
FROM menu_items AS m
JOIN order_details AS d
	ON m.ï»¿menu_item_id = d.item_id
GROUP BY item_name
ORDER BY items_count DESC # ASC to see the least ordered and DESC to see the most ordered
LIMIT 5;

-- Top 5 most spent orders
WITH total_spent AS
(
SELECT order_id,ROUND(SUM(price),2) AS total_spent_per_order
FROM menu_items AS m
JOIN order_details AS d
	ON m.ï»¿menu_item_id = d.item_id
GROUP BY order_id
)
SELECT *,
DENSE_RANK() OVER(ORDER BY total_spent_per_order DESC) AS ranking
FROM total_spent
LIMIT 5;

-- Inspect the details of the highest order 
SELECT category,COUNT(item_name) AS category_counts
FROM menu_items AS m
RIGHT JOIN order_details AS d
	ON m.ï»¿menu_item_id = d.item_id
WHERE order_id = 440
GROUP BY category; ## This the highest order we got 

-- Inspect the details of the top-5 highest order 
SELECT order_id,category,COUNT(item_name) AS category_counts
FROM menu_items AS m
RIGHT JOIN order_details AS d
	ON m.ï»¿menu_item_id = d.item_id
WHERE order_id IN (440,2075,1957,330,2675)
GROUP BY category,order_id;
#440 2075 1957 330 2675# Top five orders ids

## insights : Italian Food Is Booming at this restaurant



    