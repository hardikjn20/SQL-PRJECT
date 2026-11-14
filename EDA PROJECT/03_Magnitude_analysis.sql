
-- ! Comparing Measure values by Categories


--? 1) find total cusotmers by countries
SELECT  
        country,
        count(customer_id) as total_customer
From gold_dim_customers
GROUP BY 1;

--? 2) find total cusotmers by gender
SELECT  
        gender,
        count(customer_id) as total_customer
From gold_dim_customers
GROUP BY 1;

--? 3) find total products by category
SELECT
        category,
        count(product_id) as total_product
from gold_dim_products
GROUP BY 1;

--? 4) avg cost in each category
Select 
        category,
        avg(cost) as avg_cost
from gold_dim_products
GROUP BY 1;

--? 5) total revenue genrated for each category
Select 
        p.category,
        sum(f.sales_amount) as total_revenue
from gold_fact_sales  as f
LEFT JOIN gold_dim_products as p 
    on f.product_key = p.product_key
GROUP BY 1;

--? 6) total revenue genrated by each customer
SELECT 
        c.customer_key,
        c.first_name,
        c.last_name,
        SUM(sales_amount) as total_revenue
From gold_fact_sales as f
LEFT JOIN gold_dim_customers as c
    on f.customer_key = c.customer_key
GROUP BY 1,2,3
ORDER BY total_revenue desc;

--? 7) what is the distribution of sold items across countries
SELECT 
        c.country,
        SUM(f.quantity) as total_quantity
From gold_fact_sales as f
LEFT JOIN gold_dim_customers as c
    on f.customer_key = c.customer_key
GROUP BY 1; 