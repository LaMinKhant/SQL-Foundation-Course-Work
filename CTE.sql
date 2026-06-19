WITH CTE_Name
AS
(
--The Query logic

)
--The main query

--Find the total number of products in each Category.
WITH CategoryCount
AS
(
	SELECT ProductSubcategoryID, COUNT(*) AS TotalProducts
	FROM [Production].[Product]
	GROUP BY ProductSubcategoryID
)
SELECT PSC.Name , CC.TotalProducts
FROM CategoryCount CC
JOIN [Production].[ProductSubcategory] PSC 
ON PSC.ProductSubcategoryID = CC.ProductSubcategoryID;

--Get a list of high-priced products and low-priced products separately.
WITH HighPrice
AS
(
	SELECT Name, ListPrice 
	FROM [Production].[Product]
	WHERE ListPrice > 1000
), 
	LowPrice
AS
(
	SELECT Name, ListPrice
	FROM [Production].[Product]
	WHERE ListPrice < 100
)
SELECT 'Expensive ' AS Category, *
FROM HighPrice 
UNION ALL
SELECT 'Cheap' AS Category , * 
FROM LowPrice;

--Show product name, but replace NULL colors with 'No Color'
WITH CleanedData 
AS
(
	SELECT Name, ISNULL(Color, 'No Color') AS ProductColor
	FROM [Production].[Product]
)
SELECT * FROM CleanedData WHERE ProductColor = 'No Color';

--Join Sales Order Headers with a CTE that filters only for specific years.
WITH RecentSales
AS
(
	SELECT SalesOrderID, OrderDate, CustomerID
	FROM [Sales].[SalesOrderHeader] 
	WHERE YEAR(OrderDate) = 2014
)
SELECT RS.SalesOrderID , C.AccountNumber
FROM RecentSales AS RS
JOIN [Sales].[Customer] AS C
ON RS.CustomerID = C.CustomerID;

--Find the most expensive product in each subcategory.
WITH RankedProdcts 
AS
(
 SELECT Name, ProductSubcategoryID, ListPrice, ROW_NUMBER() OVER(PARTITION BY ProductSubcategoryID ORDER BY ListPrice DESC) AS RunkNum
 FROM [Production].[Product]
 WHERE ProductSubcategoryID IS NOT NULL
)

--Target duplicate records (if any existed) for deletion.
WITH Duplicates 
AS 
(
	SELECT Name,ROW_NUMBER() OVER(PARTITION BY Name ORDER BY ProductID) AS RowNum
	FROM  [Production].[Product]
)
DELETE FROM Duplicates WHERE ROWNUM > 1;
--SELECT * FROM Duplicates WHERE ROWNUM > 1;

--Show each salesperson's contribution as a % of total sales
WITH SalesSums 
AS 
(
	SELECT SalesPersonID, SUM(TotalDue) AS PersonalTotal
	FROM [Sales].[SalesOrderHeader]
	WHERE SalesPersonID IS NOT NULL
	GROUP BY SalesPersonID
),
GrandTotal 
AS 
(
	SELECT SUM(PersonalTotal) AS AllSales 
	FROM SalesSums
)
SELECT SalesPersonID, PersonalTotal,
(PersonalTotal / (SELECT AllSales FROM GrandTotal)) * 100 AS PercentOfTotal 
FROM SalesSums;
