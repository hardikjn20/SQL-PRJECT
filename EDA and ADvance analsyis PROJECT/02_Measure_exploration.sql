
-- ! MEASURE EXPLORATION


--? 1) find the total Sales
SELECT Sum(sales_amount) as total_sales_amount From gold_fact_sales;


--? 2) find how many items are sold
SELECT sum(quantity) as total_quantity From gold_fact_sales;


--? 3) fid average selling price
SELECT AVG(price) as avg_selling_price from gold_fact_sales;


--? 4) find total number of Orders and unique no of orders
SELECT count(order_number) as total_orders From gold_fact_sales;
SELECT count(DISTINCT order_number) as unq_orders From gold_fact_sales; 


--? 5) find total number of products
SELECT count(product_key) as total_products from gold_dim_products;
SELECT count(DISTINCT product_key) as total_products from gold_dim_products;  # same as upper one


--? 6) find total number of customers
SELECT count(customer_key) as total_cusotmers from gold_dim_customers;


--? 7) find total number of customers that has placed an order
Select count(DISTINCT customer_key) as total_cusotmer_ordered from gold_fact_sales;


-- * Generating report that shows all key metrcis of business
SELECT 'Total_sales' as measure_name, Sum(sales_amount) as measure_value From gold_fact_sales
UNION ALL
Select 'Total_quantity' as measure_name, Sum(quantity) as measure_value From gold_fact_sales
UNION ALL
Select 'avg_selling_price' as measure_name, AVG(price) as measure_value From gold_fact_sales
UNION ALL
Select 'total_orders' as measure_name, Count(DISTINCT order_number) as measure_value From gold_fact_sales
UNION ALL
Select 'total_Products' as measure_name, Count(product_id) as measure_value From gold_dim_products
UNION ALL
Select 'total_Customers' as measure_name, Count(customer_id) as measure_value From gold_dim_customers
UNION ALL
Select 'Customers_order_placed' as measure_name, Count(DISTINCT customer_key) as measure_value From gold_fact_sales

