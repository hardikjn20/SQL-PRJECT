

-- !DIMENSION EXPLORATION

--? 1) Explore all Countries our customers come from

SELECT DISTINCT country from gold_dim_customers;

--? 2) Explore all Categories "The major Divisions "

Select Distinct category, subcategory, product_name 
from gold_dim_products
ORDER BY 1,2,3 ;


--! DATES EXPLORATION

--? 1) find the date of the first and last order ,years of sales are available 
			-- MYSQL
 
SELECT 
		MIN(order_date) as first_order_Date,
		MAX(order_date) as last_order_Date,
        timestampdiff(year , MIN(order_date) , MAX(order_date)) as order_range_yrs,
        timestampdiff(month , MIN(order_date) , MAX(order_date)) as order_range_months
from gold_fact_sales ;

			-- SQL SERVER MATCH 

SELECT 
		MIN(order_date) as first_order_Date,
	 	MAX(order_date) as last_order_Date,
        YEAR(MAX(order_date)) - YEAR(MIN(order_date)) as order_range_yrs,
-- Added parentheses around the year difference here:
		((YEAR(MAX(order_date)) - YEAR(MIN(order_date))) * 12) + 
		(MONTH(MAX(order_date)) - MONTH(MIN(order_date))) AS order_range_months
FROM gold_fact_sales; 

--? 2)find the yungest and oldest customer
SELECT 
	Max(birthdate) as young_cust,
	Min(birthdate) as old_cust
From gold_dim_customers ; 

--? 3) age of oldest and youngest cusomter
SELECT 
	  min(birthdate) as oldest,
	  TIMESTAMPDIFF(year, Min(birthdate), CURDATE()) as oldest_age,
	  max(birthdate) as youngest,
	  TIMESTAMPDIFF(year, Max(birthdate), CURDATE()) as youngest_age
From gold_dim_customers;

