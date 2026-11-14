-- SQLBook: Code

-- ? 1) Analyze the yearly performance of products by comparing each product's sales to both its avg sales performance and the previous year sales 

CREATE OR REPLACE VIEW vw_product_yearly_sales_performance AS (
WITH Yearly_product_sales as (
SELECT 
        YEAR(f.order_date) as order_yr,
        p.product_name,
        SUM(f.sales_amount) as current_sales
from gold_fact_sales as f
LEFT JOIN gold_dim_products as p          
    on f.product_key = p.product_key      
where order_date is NOT null
GROUP BY 1,2
) , 
avg_product_sales as (
SELECT 
        order_yr,
        product_name,
        current_sales,
        ROUND(AVG(current_sales) OVER(PARTITION BY product_name ),0) as Avg_sales
from Yearly_product_sales
) , 
diff_btw_current_and_avg_sales as (
SELECT  
        *,
        ROUND ((current_sales - Avg_sales) ,0) as diff_avg,
    CASE 
        WHEN ROUND ((current_sales - Avg_sales) ,0) > 0 THEN 'Above avg'
        WHEN ROUND ((current_sales - Avg_sales) ,0) < 0 THEN 'Below avg'
        else 'Avg'
    END as Avg_change
from avg_product_sales 
),
previous_yr_sales as (
select 
    *,
    LAG(current_sales) OVER(PARTITION BY product_name order by order_yr) as py_sales
from diff_btw_current_and_avg_sales
)

select 
        *,
        (current_sales - py_sales) as diff_yr_sales,
    CASE 
        WHEN (current_sales - py_sales) > 0 THEN 'Increase'
        WHEN (current_sales - py_sales) < 0 THEN 'Decrease'
        else 'no change'
    END as py_change
from previous_yr_sales
) 



SELECT * FROM vw_product_yearly_sales_performance; 