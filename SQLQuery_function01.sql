--Create a function that adds a "Currency" symbol ($) to a decimal price.
CREATE FUNCTION dbo.udf_addcurrency (@ListPrice MONEY)
RETURNS VARCHAR(20)
AS 
BEGIN
    RETURN '$' + CAST(@ListPrice AS VARCHAR(20))
END
GO

SELECT Name, ListPrice, dbo.udf_addcurrency(ListPrice) AS Currency
FROM [Production].[Product];

--Create a function to calculate a 10% tax on any given value.
CREATE FUNCTION dbo.udf_Tax (@ListPrice MONEY)
RETURNS MONEY
AS 
BEGIN
    RETURN @ListPrice * 0.01
END
GO

SELECT Name, ListPrice, dbo.udf_Tax(ListPrice) AS Tax
FROM [Production].[Product];

--Create a function that joins First, Middle, and Last names into one string.
SELECT top 10 * FROM [Person].[Person]
CREATE FUNCTION dbo.udf_name (@FirstName NAME, @LastName NAME)
RETURNS NVARCHAR(50)
AS 
BEGIN
    RETURN @FirstName + @LastName
END
GO

SELECT FirstName, LastName, dbo.udf_name(FirstName,LastName) AS Fulll_Name
FROM [Person].[Person]

--Return a "Stock Level" status string: 'High' if > 100,'Low' otherwise.
CREATE FUNCTION dbo.udf_Stocklevel(@Quantity SMALLINT)
RETURNS VARCHAR(50)
AS
BEGIN
    DECLARE @status VARCHAR(50)
    IF @Quantity > 100 
    SET @status = 'High'
    ELSE 
    SET @status = 'Low'
    RETURN @status
END
GO

SELECT ProductID, Quantity , dbo.udf_Stocklevel(Quantity) AS Stock_status
FROM [Production].[ProductInventory]

DROP FUNCTION dbo.udf_Stocklevel 
SELECT top 10 * FROM [Production].[ProductInventory]

--Convert Weight from Pounds to Kilograms (1 lb = 0.453 kg).

SELECT * FROM[Production].[Product]
--WeightUnitMeasure Code
CREATE FUNCTION dbo.udf_Lb_to_Kg(@Weight decimal(8,2))
RETURNS DECIMAL(8,2)
AS
BEGIN
    RETURN @Weight * 0.453
END
GO

SELECT ProductID, Name, Weight , dbo.udf_Lb_to_Kg(Weight) AS 'Pounds to Kilograms'
FROM [Production].[Product]

