-- =========================================================================================
-- SQL RETAIL SALES ANALYSIS PROJECT:
-- DATABASE: retail
-- =========================================================================================




-- ==========================================================================================
-- CREATE TABLE:
-- ==========================================================================================

DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales
(
transaction_id INT PRIMARY KEY,
sale_date DATE,
sale_time TIME,
customer_id INT,
gender VARCHAR(15),
age INT,
category VARCHAR(20),
price_per_unit FLOAT,
quantity INT,
cogs FLOAT,
total_sale FLOAT
);

-- TO VIEW THE TABLE.......

SELECT * FROM retail_sales;

-- ==================================================================================

-- DATA CLEANING...

-- ==================================================================================

-- Check records contaiming null value...

SELECT * FROM retail_sales
WHERE transaction_id IS NULL
OR sale_date IS NULL
OR sale_time IS NULL
OR customer_id IS NULL
OR gender IS NULL
OR age IS NULL
OR category IS NULL
OR price_per_unit IS NULL
OR quantity IS NULL
OR cogs IS NULL
OR total_sale IS NULL;

-- Delete rows containing NULL values or blank strings....

DELETE FROM retail_sales
WHERE transaction_id IS NULL
OR sale_date IS NULL
OR sale_time IS NULL
OR customer_id IS NULL
OR gender IS NULL
OR age IS NULL
OR category IS NULL
OR price_per_unit IS NULL
OR quantity IS NULL
OR cogs IS NULL
OR total_sale IS NULL;

SELECT * FROM retail_sales;

-- Replace M with MALE and F with FEMALE....

UPDATE retail_sales
SET gender=
CASE WHEN gender='M' THEN 'Male'
WHEN gender='F' THEN 'Female'
ELSE gender
END
WHERE gender IN('M','F');

SELECT DISTINCT gender from retail_sales;

-- ======================================================================
-- DATA ANALYSIS AND BUISNESS QUESTIONS.....
-- ======================================================================

-- Q1.) Retrieve all columns for sales made on November 5,2022.

SELECT * FROM retail_sales
WHERE sale_date='2022-11-5';

-- Q2.) Retrieve all transacions where the category is Clothing,
--quantity sold is greater than 2 and the transaction occured in November 2022.

SELECT * FROM retail_sales
WHERE category='Clothing'AND quantity>2 AND sale_date BETWEEN '2022-11-01' AND '2022-11-30'
ORDER BY quantity ASC;

-- Q3.) Calculate total sales revenue and the total number of transactions for each product category.
Select category,sum(total_sale)AS total_sales_revenue,
count(transaction_id)AS total_number_of_transactions
from retail_sales
group by category;

-- Q4.) Find the average age of customers who purchased products from the beauty category.

SELECT ROUND(AVG(AGE),2)AS avg_age_customers FROM retail_sales
WHERE category='Beauty';

-- Q5.) Retrieve all transactions where total_sales exceed 1000.

SELECT * FROM retail_sales
WHERE total_sale>1000
ORDER BY total_sale DESC;

-- Q6.) Calculate the total number of transactions made by each gender in each product category.

Select gender,category,
count(transaction_id)AS total_number_of_transactions
from retail_sales
group by gender,category;

-- Q7.) Calculate total monthly sales for each year and identify the best_selling month in each year.

select * from retail_sales;
WITH monthly_sales AS
(
SELECT EXTRACT(YEAR FROM sale_date)AS YEAR,
 EXTRACT(MONTH FROM sale_date)AS MONTH,
 SUM(total_sale)AS Total_sales,
 RANK()OVER(PARTITION BY  EXTRACT(YEAR FROM sale_date) ORDER BY SUM(total_sale)DESC
)AS rnk
FROM retail_sales
GROUP BY 1,2
)
SELECT* FROM monthly_sales
WHERE rnk=1;

-- Q8.) Identify the top 5 customers based on their highest total sales.

SELECT customer_id,sum(total_sale)AS total_sales FROM retail_sales
GROUP BY customer_id 
ORDER BY total_sales DESC
LIMIT 5;

-- Q9.) Calculate the number of unique customers who purchased products from each category.

SELECT category,count(DISTINCT customer_id)AS unique_customers
FROM retail_sales
GROUP BY category;

-- Q10.) Categorize transactions into Morning,Afternoon and evening shifts and count the orders in each shifts
--    MORNING: Before 12:00 PM
--    AFTERNOON: 12:00 PM TO 6:00 PM
--    EVENING: 6:00 PM Onwaeds

select CASE 
WHEN sale_time<'12:00:00'THEN 'MORNING'
WHEN sale_time<'18:00:00'THEN 'AFTERNOON'
ELSE('EVENING')
END AS shift,
COUNT(*)AS total_orders
FROM retail_sales
GROUP BY shift ORDER BY total_orders DESC;




 












        
