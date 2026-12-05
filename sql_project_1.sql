-- table creation
CREATE TABLE retail_sales (
		transactions_id	INT PRIMARY KEY,
		sale_time	TIME,
		sale_date DATE,
		customer_id INT,
		gender	VARCHAR(15),
		age	INT,
		category VARCHAR(11),
		quantiy	INT,
		price_per_unit	FLOAT,
		cogs FLOAT,
total_sale FLOAT

) ;

SELECT * 
FROM retail_sales;

SELECT * 
FROM retail_sales
LIMIT 10;

SELECT 
COUNT(*)
 FROM retail_sales;
-- data cleaning
SELECT * 
FROM retail_sales
WHERE 
	transactions_id IS NULL
	OR
    sale_date is NULL
    OR
    sale_time IS NULL
    OR 
    customer_id IS NULL
    OR
    gender IS NULL
    OR
    age IS NULL
    OR 
    category IS NULL
    OR
    quantiy is NULL
    OR 
    price_per_unit IS NULL 
    OR
    cogs IS NULL 
    OR
    total_sale IS NULL;

-- data exploration
-- How many sales does this business have? =1987

SELECT COUNT(*) total_sales
 FROM retail_sales;
-- how many unique categories are there?

SELECT COUNT(DISTINCT customer_id)
 FROM retail_sales;
-- how many unigue categories are there?

SELECT COUNT(DISTINCT category)
 FROM retail_sales;

-- DATA ANALYTICS AND BUSINESS SOLUTIONS
-- Write a SQL query to retrieve all columns for sales made on '2022-11-05:

SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';

-- Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:
SELECT * 
FROM retail_sales
WHERE 
category = "Clothing" 
AND 
quantiy >= 4 
 AND 
sale_date BETWEEN '2022-11-01' AND '2022-11-30';

-- Write a SQL query to calculate the total sales (total_sale) for each category.:
SELECT category,  SUM(total_sale) AS percategory_total_sale,
COUNT(*) AS total_orders
FROM retail_sales
GROUP BY 1;

--  Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:

SELECT AVG(age) AS avg_age
FROM retail_sales
WHERE category ='Beauty';

-- Write a SQL query to find all transactions where the total_sale is greater than 1000.:
SELECT transactions_id, total_sale
FROM retail_sales
WHERE total_sale > 1000
GROUP BY 1;

-- Write a SQL query to find the total number of transactions (transaction_id)in each category.: made by each gender 
SELECT COUNT(*) AS total_trans,  category, gender  
FROM retail_sales
GROUP BY 2, 3;

-- Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:
SELECT 
year,
month,
total_sales_avg,
rank_rank
 FROM
(
SELECT 
	YEAR(sale_date) AS year,
	MONTH(sale_date) AS month,
AVG(total_sale) AS total_sales_avg,
-- WINDOW FUNCTION
RANK() OVER(PARTITION BY YEAR(sale_date) ORDER BY AVG(total_sale) DESC ) AS rank_rank
FROM retail_sales
	GROUP BY 1,2
   -- ORDER BY 1, 3 DESC;
   ) AS t1
   WHERE rank_rank = 1;
   
-- **Write a SQL query to find the top 5 customers based on the highest total sales **:
SELECT 
	customer_id, 
	SUM(total_sale) AS ttl_sl
FROM retail_sales
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;

-- Write a SQL query to find the number of unique customers who purchased items from each category.:
SELECT 
category,
COUNT( DISTINCT customer_id)
FROM retail_sales
GROUP BY 1;

-- Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):
-- CTE Common table expressions
WITH sales_shift
AS
(
SELECT * ,
	CASE
		WHEN HOUR(sale_time) < 12 THEN 'Morning'
        WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
	END AS SHIFT
FROM retail_sales
)
SELECT
SHIFT,
COUNT(*) as total_orders
 FROM sales_shift
 GROUP BY 1;






