--Windows Function
SELECT * from Sales.Orders
--Total sales
SELECT 
SUM(Sales) TotalSales 
FROM Sales.Orders

--Total sale for each prodect
SELECT 
ProductID, 
SUM(Sales) TotalSales
from Sales.Orders
GROUP BY ProductID

--Find total sale with orderid and order date 
SELECT 
    ProductId,
    SUM(Sales) OVER(PARTITION BY ProductID) TotalSalesByProduct
from Sales.Orders
