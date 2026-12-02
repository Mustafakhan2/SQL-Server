SELECT 
	e.FirstName, 
	e.LastName
FROM Sales.Employees e

UNION

SELECT 
	c.FirstName, 
	c.LastName
FROM Sales.Customers c

SELECT 
	e.FirstName, 
	e.LastName
FROM Sales.Employees e

UNION ALL

SELECT 
	c.FirstName, 
	c.LastName
FROM Sales.Customers c

SELECT 
	e.FirstName, 
	e.LastName
FROM Sales.Employees e

EXCEPT

SELECT 
	c.FirstName, 
	c.LastName
FROM Sales.Customers c

SELECT 
	e.FirstName, 
	e.LastName
FROM Sales.Employees e

INTERSECT

SELECT 
	c.FirstName, 
	c.LastName
FROM Sales.Customers c