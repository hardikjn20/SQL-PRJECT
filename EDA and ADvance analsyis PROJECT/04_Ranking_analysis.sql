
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


--? 3) Find the top 10 customers who hae generated higest revenue 
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    Sum(f.sales_amount) as total_revenue
from gold_fact_sales as f 
LEFT JOIN gold_dim_customers as c 
    on f.customer_key  = c.customer_key
GROUP BY 1,2,3
order by total_revenue DESC
LIMIT 10 ;

--? 4) the 3 customers with the lowest order placed 
SELECT 
    c.customer_key,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT order_number) AS total_orders
FROM gold_fact_sales f
LEFT JOIN gold_dim_customers c
    ON c.customer_key = f.customer_key
GROUP BY 1,2,3
ORDER BY total_orders 
limit 3 ;
