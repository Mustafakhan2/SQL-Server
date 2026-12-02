SELECT
    e.FirstName
   ,e.LastName
FROM Sales.Employees e

UNION

SELECT
    c.FirstName
   ,c.LastName
FROM Sales.Customers c

SELECT
    e.FirstName
   ,e.LastName
FROM Sales.Employees e

UNION ALL

SELECT
    c.FirstName
   ,c.LastName
FROM Sales.Customers c

SELECT
    e.FirstName
   ,e.LastName
FROM Sales.Employees e

EXCEPT

SELECT
    c.FirstName
   ,c.LastName
FROM Sales.Customers c

SELECT
    e.FirstName
   ,e.LastName
FROM Sales.Employees e

INTERSECT

SELECT
    c.FirstName
   ,c.LastName
FROM Sales.Customers c

SELECT
'Order' AS FROM_Table,
    [OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
FROM Sales.Orders o
UNION
SELECT
'Order Archieve' AS FROM_Table,
    [OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
FROM Sales.OrdersArchive oa
ORDER BY o.OrderID