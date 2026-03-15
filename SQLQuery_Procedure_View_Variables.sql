--Create an SP usp_UpdateProductPrice that takes a @ProductID and a @NewPrice, then updates the ListPrice in Production.Product.

CREATE PROCEDURE usp_UpdateProductPrice @ProductID INT , @NewPrice money
AS 
BEGIN
UPDATE Production.Product
SET ListPrice  = @NewPrice
WHERE ProductID = @ProductID
END;
SELECT TOP 5 * FROM Production.Product

EXEC usp_UpdateProductPrice 1, 100

--Declare two variables, @StartTime and @EndTime. Find all sales orders in Sales.SalesOrderHeader placed between '2011-05-31' and '2011-06-01'.

SELECT TOP 5 * FROM Sales.SalesOrderHeader

DECLARE @StartTime AS Date
SET @StartTime = '2011-05-31'
DECLARE @EndTime AS Date
SET @EndTime = '2011-06-01'
SELECT * 
FROM Sales.SalesOrderHeader
WHERE OrderDate 
BETWEEN @StartTime AND @EndTime

SELECT * 
FROM Sales.SalesOrderHeader
WHERE OrderDate 
BETWEEN '2011-05-31' AND '2011-06-01'

CREATE PROCEDURE sp_salesorder @StartTime DATE, @EndTime DATE
AS 
BEGIN
SELECT * 
FROM Sales.SalesOrderHeader
WHERE OrderDate 
BETWEEN @StartTime AND @EndTime
END;

EXEC sp_salesorder '2011-05-31', '2011-06-01'