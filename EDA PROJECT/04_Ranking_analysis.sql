
-- ! RANKING ANALYSIS 


--? 1) Which 5 products generate the highest revenue
Select 
        p.product_name,
        DENSE_RANK() OVER(order by sum(f.sales_amount) DESC) as rank_product
from gold_fact_sales as f
LEFT JOIN gold_dim_products as p
    on f.product_key = p.product_key
GROUP BY 1
LIMIT 5;


--? 2) what are the 5 worst-performing products in term of sales
Select 
        p.product_name,
        sum(f.sales_amount) as total_revenue
from gold_fact_sales as f
LEFT JOIN gold_dim_products as p
    on f.product_key = p.product_key
GROUP BY p.product_name
ORDER BY total_revenue 
LIMIT 5;