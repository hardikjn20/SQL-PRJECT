
-- ! DATA SEGMENTATION


--? 1) Segment products into cost ranges and  count how many products fall into each segment

With product_segments as (
SELECT
        product_key,
        product_name,
        cost,
    CASE
        When cost < 100 then 'Below 100'
        WHEN cost BETWEEN 100 and 500 then '100-500'
        WHEN cost BETWEEN 500 and 1000 then '500-1000'
        else 'Above 1000'
    END as Cost_ranges
FROM gold_dim_products
)

SELECT 
        Cost_ranges,
        count(product_key)  as total_prodcuts
from product_segments
GROUP BY 1;


--? 2) Group customers into three segments based on their spending behavior: 
    -- VIP: Customers with at least 12 months of history and spending more than €5,000. 
    -- Regular: Customers with at least 12 months of history but spending €5,000 or less.
    -- New: Customers with a lifespan less than 12 months.
    -- And find the total number of customers by each group


-- ^ ANOTHER BETTER WAY

WITH customer_spending AS (
    SELECT
        c.customer_key,
        SUM(f.sales_amount) AS total_spending,
        TIMESTAMPDIFF(MONTH, MIN(f.order_date), MAX(f.order_date)) AS lifespan
    FROM gold_fact_sales AS f
    LEFT JOIN gold_dim_customers AS c
        ON f.customer_key = c.customer_key
    GROUP BY c.customer_key
),
customer_segmented AS (
    SELECT 
        customer_key,
        CASE 
            WHEN lifespan >= 12 AND total_spending > 5000 THEN 'VIP'
            WHEN lifespan >= 12 AND total_spending <= 5000 THEN 'Regular'
            ELSE 'New'
        END AS customer_segment
    FROM customer_spending
)
-- MAIN QUERY 
SELECT 
    customer_segment,
    COUNT(customer_key) AS total_customer
FROM customer_segmented
GROUP BY customer_segment;



-- * not effiecent way 
/* with customer_spending as (
SELECT
        c.customer_key,
        SUM(f.sales_amount) as total_spending,
        MIN(f.order_date) as first_order,
        MAX(f.order_date) as last_order,
        TIMESTAMPDIFF(MONTH, MIN(f.order_date), MAX(f.order_date)) AS lifespan
FROM gold_fact_sales as f
LEFT JOIN gold_dim_customers as c
    on f.customer_key = c.customer_key
GROUP BY 1
)

Select
        customer_segment,
        count(customer_key) as total_cusotmer
From (
        Select 
                customer_key,
            CASE 
                WHEN lifespan >= 12 and total_spending > 5000 then "VIP"
                WHEN lifespan >= 12 and total_spending <= 5000 then "Regular"
                else 'New'
            END customer_segment
        from customer_spending
) t 
GROUP BY customer_segment ; */