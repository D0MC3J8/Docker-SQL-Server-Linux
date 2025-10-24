




-- SuperType: Master Table for all Entities 
SELECT TOP 100 * FROM Person.BusinessEntity 

-- Person SubType of BusinessEntity SuperType
SELECT TOP 100 * FROM Person.Person

-- Employee SubType of BusinessEntity SuperType 
SELECT TOP 100 * FROM HumanResources.Employee

-- Employee SubType of BusinessEntity SuperType
SELECT TOP 100 * FROM Sales.SalesPerson

-- Vendor SubType of BusinessEntity SuperType
SELECT TOP 100 * FROM Purchasing.Vendor

-- Store SubTytpe of BusinessEntity SuperType 
SELECT TOP 100 * FROM Sales.Store

-- Polymorphic Customer Type of BusinessEntity SuperType represented in a polymorphic relationship: CustomerID = BusinessEntityID
SELECT pp.BusinessEntityID, sc.CustomerID, pp.FirstName, pp.LastName FROM Person.Person pp
LEFT OUTER JOIN Sales.Customer sc on pp.BusinessEntityID = SC.CustomerID

SELECT TOP 100 pp.BusinessEntityID, soh.CustomerID, pp.FirstName, pp.LastName, soh.* FROM Sales.SalesOrderHeader soh 
INNER JOIN Person.Person pp on pp.BusinessEntityID = soh.CustomerID


-- SalesPerson Territory SCD Type 2 
SELECT TOP 100 * FROM SALES.SalesTerritoryHistory

SELECT TOP 100 * FROM Person.BusinessEntityContact