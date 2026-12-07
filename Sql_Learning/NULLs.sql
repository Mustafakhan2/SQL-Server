SELECT
	CustomerID,
	Score,
	AVG(Score) OVER () avgScore1,
	AVG(COALESCE(Score, 0)) OVER () avgScore2
from Sales.Customers

SELECT
	FirstName, 
	LastName,
	CONCAT(FirstName, ' ', COALESCE(LastName, '')) fullName,
	Score, 
	COALESCE(Score, 0) + 10 AS BonusPoints
from Sales.Customers

SELECT
CustomerID, 
Score
from Sales.Customers
ORDER BY CASE WHEN Score is NULL then 1 else 0 end, Score