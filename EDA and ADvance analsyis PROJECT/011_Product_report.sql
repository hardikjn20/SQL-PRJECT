/*
===============================================================================
Product Report
===============================================================================
Purpose:
    - This report consolidates key product metrics and behaviors.

Highlights:
    1. Gathers essential fields such as product name, category, subcategory, and cost.
    2. Segments products by revenue to identify High-Performers, Mid-Range, or Low-Performers.
    3. Aggregates product-level metrics:
       - total orders
       - total sales
       - total quantity sold
       - total customers (unique)
       - lifespan (in months)
    4. Calculates valuable KPIs:
       - recency (months since last sale)
       - average order revenue (AOR)
       - average monthly revenue
===============================================================================
*/


WITH base_query as (
        SELECT
                f.order_number,
                f.order_date,
                f.customer_key,
                f.sales_amount,
                f.quantity,
                p.product_key,
                p.product_name,
                p.category,
                p.subcategory,
                p.cost
        from gold_fact_sales as f 
        LEFT JOIN gold_dim_products as p 
            on f.product_key = p.product_key
        WHERE order_date is not NULL
),
product_aggregation as (
        SELECT
                product_key,
                product_name,
                category,
                subcategory,
                cost,
        TIMESTAMPDIFF(month, min(order_date) , Max(order_date)) as lifespan,
        MAX(order_date ) as last_sale_date,
        count(DISTINCT order_number) as total_order,
        count(DISTINCT customer_key) as total_customers,
        sum (sales_amount) as total_sales,
        SUM (quantity) as total_qunatity,
        ROUND(AVG(CAST(sales_amount as FLOAT) / NULLIF(quantity,0)),1) as Avg_selling_price
From base_query
GROUP BY 1,2,3,4,5
)

SELECT 
        product_key,
        product_name,
        category,
        subcategory,
        cost,
        last_sale_date,
        TIMESTAMPDIFF(month,last_sale_date,CURRENT_DATE()) as recency,
    CASE 
        WHEN  total_sales > 50000 then 'High-Performer'
        WHEN total_sales >= 10000 then 'Mid-range'
        else 'Low-Performer'
    END as product_segment,
        lifespan,
        total_order,
        total_sales,
        total_qunatity,
        total_customers,
        Avg_selling_price,
    CASE 
        WHEN total_order = 0 THEN 0  
        ELSE  
            total_sales / total_order
    END as Avg_order_revenue,
    CASE 
        WHEN lifespan = 0  THEN  total_sales
        ELSE  
            round((total_sales / lifespan),1)
    END as Avg_monthly_revenue
from product_aggregation