
-- ! CUMULATIVE ANALYSIS


--? 1) Calculate the total sales per month and the running total of sales over time

SELECT
        order_date,
        total_sales,
        SUM(total_sales) OVER(ORDER BY order_date) as running_total_sales,
        # SUM(total_sales) OVER ( PARTITION BY order_date ORDER BY order_date  ROWS BETWEEN 2 PRECEDING AND CURRENT ROW ) AS rolling_3m_sales,
        Round(AVG(avg_price) OVER(ORDER BY order_date ),0) as moving_avg
FROM (
        SELECT
            DATE_FORMAT(order_date , '%y-%m-01') as order_date,
            sum (sales_amount) as total_sales,
            AVG(price) as avg_price
        from gold_fact_sales
        WHERE order_date is not NULL 
        GROUP BY 1
    ) t