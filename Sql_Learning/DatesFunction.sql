SELECT 
	o.OrderID, 
	o.CreationTime, 
	DATEPART(YEAR, o.CreationTime)
from Sales.Orders o

SELECT 
	o.OrderID, 
	o.OrderDate,
	DATEADD(year, 2, o.OrderDate) AS TwoYearsLater,
	DATEADD(month, 3, o.OrderDate) AS TwoYearsLater, 
	DATEADD(DAY, -10, o.OrderDate) AS TenDaysBefore
from Sales.Orders o

SELECT 
	e.FirstName, 
	e.BirthDate, 
	DATEDIFF(YEAR, e.BirthDate, GETDATE()) AS Age
FROM Sales.Employees e

SELECT  
	month(o.OrderDate), 
	AVG(DATEDIFF(DAY, o.OrderDate, o.ShipDate)) AvgShipDays
from Sales.Orders o
GROUP BY month(o.OrderDate)