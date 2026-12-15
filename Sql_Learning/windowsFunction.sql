 --Aggregate functions 
SELECT 
    customer_id,
    COUNT(*) totalOrder, 
    SUM(sales) totalSales, 
    MAX(sales) highestSales, 
    MIN(sales) lowestSales
FROM orders
GROUP BY customer_id