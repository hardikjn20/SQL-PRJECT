
-- ! CUSTOMER REPROTING

/*
Purpose:  This report consolidates key customer metrics and behaviors

Highlights:
    1. Gathers essential fields such as names, ages, and transaction details.
	2. Segments customers into categories (VIP, Regular, New) and age groups.
    3. Aggregates customer-level metrics:
	   - total orders
	   - total sales
	   - total quantity purchased
	   - total products
	   - lifespan (in months)
    4. Calculates valuable KPIs: 
	    - recency (months since last order)
		- average order value
		- average monthly spend
*/

/* 
-- ^ STEPS 

1) BASE DATA  (CTE MAI DAL DUGA )
 start selecting data from database strt from fact table then join with dimension table then filter dtaa  

2) TRANSFROMATION
3) AGGREGATION (CTE)
*/



WITH base_query as (
        SELECT
                f.order_number,
                f.product_key,
                f.order_date,
                f.quantity,
                f.sales_amount,
                c.customer_key,
                CONCAT_WS(' ',c.first_name,c.last_name) as customer_name,
                TIMESTAMPDIFF (YEAR,c.birthdate,CURRENT_DATE) as age,
                c.customer_number
        from gold_fact_sales as f 
        LEFT JOIN gold_dim_customers as c 
            on f.customer_key = c.customer_key
        WHERE order_date is not NULL
),
customer_aggregation as (
SELECT
        customer_key,
        customer_number,
        customer_name,
        age,
        count(DISTINCT order_number) as total_order,
        sum (sales_amount) as total_sales,
        SUM (quantity) as total_qunatity,
        COUNT (DISTINCT product_key) as total_product,
        MAX(order_date ) as last_order_date,
        TIMESTAMPDIFF(month,min(order_date) , Max(order_date)) as lifespan
From base_query
GROUP BY 1,2,3,4
)

SELECT 
        customer_key,
        customer_number,
        customer_name,
    CASE 
        WHEN lifespan >= 12 and total_sales > 5000 then 'VIP'
        WHEN lifespan >= 12 and total_sales <= 5000 then 'Regular'
        else 'New'
    END as cust_segment,
        age,
    CASE 
        WHEN  age < 20  THEN 'Under 20'  
        WHEN  age between 20 and 29  THEN '20-29'  
        WHEN  age between 30 and 39  THEN '30-39'
        when age between 40 and 49 then '40-49'  
        ELSE  '50 and above ' 
    END AS age_group ,
        last_order_date,
        TIMESTAMPDIFF(month,last_order_date,CURRENT_DATE()) as recency_in_month,
        total_order,

      
    CASE
        WHEN total_order = 0 then 0
        else
            ROUND(total_sales/total_order,1) 
    END as Avg_order_value ,

    CASE 
        WHEN lifespan = 0 THEN total_sales  
        ELSE  
            ROUND(total_sales / lifespan , 1)
    END as Avg_monthly_spend,

        total_sales,
        total_qunatity,
        total_product,
        lifespan
from customer_aggregation