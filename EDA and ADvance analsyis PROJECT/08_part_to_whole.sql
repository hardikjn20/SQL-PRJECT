
-- ! PART TO WHOLE (Proportional)

--? 1) which categories contribute the most to overall Sales 

WITH category_sales AS (
Select 
    p.category as category,
    sum(f.sales_amount) as total_sales
FROM gold_fact_sales as f
LEFT JOIN gold_dim_products as p 
    on f.product_key = p.product_key
GROUP BY 1
)

SELECT  
    category,
    total_sales,
    SUM(total_sales) OVER() as overall_sales,
   ROUND( ( CAST (total_sales as FLOAT ) / SUM(total_sales) OVER() ) * 100, 2) as percentage_of_totals 
from category_sales