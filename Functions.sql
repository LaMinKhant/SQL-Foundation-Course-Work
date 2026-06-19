--Create a function that adds a "Currency" symbol ($) to a decimal price.
CREATE FUNCTION dbo.udf_AddCurrency(@ListPrice MONEY)
RETURNS VARCHAR(20)
AS 
BEGIN
	RETURN  '$' + CAST(@ListPrice AS VARCHAR(20))
END 
GO

DROP FUNCTION dbo.udf_AddCurrency

SELECT Name, ProductNumber, ListPrice, dbo.udf_AddCurrency(ListPrice) AS Cyrrency
FROM [Production].[Product]

--Create a function to calculate a 10% tax on any given value.
CREATE FUNCTION dbo.udf_Tax(@ListPrice MONEY)
RETURNS MONEY
AS
BEGIN
	RETURN @ListPrice * 0.01
END
GO

SELECT name, ListPrice, dbo.udf_Tax(ListPrice)
FROM [Production].[Product]


--Create a function that joins First, Middle, and Last names into one string.
CREATE FUNCTION dbo.udf_Name(@FirstName NAME, @MiddleName NAME, @LastName NAME)
RETURNS NAME
AS
BEGIN
	RETURN @FirstName +' ' + @MiddleName + ' ' + @LastName
END
GO
--DROP FUNCTION dbo.udf_Name

SELECT BusinessEntityID, PersonType, dbo.udf_Name(FirstName, MiddleName, LastName)
FROM [Person].[Person]

SELECT BusinessEntityID, PersonType,FirstName, MiddleName, LastName
FROM [Person].[Person]

--Return a "Stock Level" status string: 'High' if > 100,'Low' otherwise.
CREATE FUNCTION dbo.udf_StockLevel(@Quantity SMALLINT)
RETURNS VARCHAR(30)
AS 
BEGIN
	DECLARE @Status VARCHAR(30)
	IF @Quantity > 100
	SET @Status = 'High'
	ELSE 
	SET @Status = 'Low'
	RETURN @Status
END 
GO

SELECT ProductID, Quantity , dbo.udf_StockLevel(Quantity) AS StockLevel
FROM [Production].[ProductInventory]

--Convert Weight from Pounds to Kilograms (1 lb = 0.453 kg).
CREATE FUNCTION dbo.udf_WeightConvert(@Weight DECIMAL(8,2))
RETURNS DECIMAL(8,2)
AS
BEGIN
	RETURN @Weight * 0.453
END
GO

SELECT ProductID, Name, Weight , dbo.udf_WeightConvert(Weight) AS 'LB to Kg'
FROM [Production].[Product]
