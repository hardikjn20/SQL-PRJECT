
-- ! CHNAGE OVER TIME TRENDS


-- ^ BY YEAR
Select 
        year (order_date) as order_yr,
       SUM ( sales_amount) as total_sales,
       COUNT(DISTINCT customer_key) as Total_customer,
       SUM (quantity) as total_quant
From gold_fact_sales
where order_date is not NULL
GROUP BY 1
ORDER BY 1; 


-- ^ BY MONTH
Select 
       Month (order_date) as order_month,
       SUM ( sales_amount) as total_sales,
       COUNT(DISTINCT customer_key) as Total_customer,
       SUM(quantity) as total_quant
From gold_fact_sales
where order_date is not NULL
GROUP BY 1
ORDER BY 1; 


--^ BY year and Month 
SELECT
    Year(order_date) as order_yr,
    Month(order_date) as order_month,
    Sum(sales_amount) as total_sales,
    COUNT(DISTINCT customer_key) as total_cusstomer,
    sum(quantity) as total_quantity
From gold_fact_sales
where order_date is not NULL
GROUP BY 1,2
ORDER BY 1,2;


--? EASY WAY
SELECT
    DATE_FORMAT(order_date, '%y-%b') as order_date,
    Sum(sales_amount) as total_sales,
    COUNT(DISTINCT customer_key) as total_cusstomer,
    sum(quantity) as total_quantity
From gold_fact_sales
where order_date is not NULL
GROUP BY 1
ORDER BY 1;