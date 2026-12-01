/*
    Course: IT143
    Assignment: 6.3 Performance Analysis
    Description: Demonstrates execution plans, missing index recommendations,
                 and performance improvement across two AdventureWorks2022 tables.
*/

USE AdventureWorks2022;
GO

-------------------------------------------------------------------------
-- QUERY 1: Person.Address (Filtering on unindexed character column: City)
-------------------------------------------------------------------------
-- Step 1: Run query before index to observe Index Scan and Missing Index recommendation
SELECT AddressID, AddressLine1, City, PostalCode
FROM Person.Address
WHERE City = 'Bothell';
GO

-- Step 2: Drop existing index if present, then create recommended nonclustered index
DROP INDEX IF EXISTS IX_Address_City ON [Person].[Address];
GO

CREATE NONCLUSTERED INDEX IX_Address_City
ON [Person].[Address] ([City]);
GO

-- Step 3: Re-run query to verify Index Seek and improved execution plan
SELECT AddressID, AddressLine1, City, PostalCode
FROM Person.Address
WHERE City = 'Bothell';
GO


-------------------------------------------------------------------------
-- QUERY 2: Sales.SalesOrderDetail (Filtering on unindexed character column: CarrierTrackingNumber)
-------------------------------------------------------------------------
-- Step 1: Run query before index to observe Clustered Index Scan and Missing Index recommendation
SELECT SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, CarrierTrackingNumber
FROM Sales.SalesOrderDetail
WHERE CarrierTrackingNumber = '4911-403C-98';
GO

-- Step 2: Drop existing index if present, then create recommended nonclustered index
DROP INDEX IF EXISTS IX_SalesOrderDetail_CarrierTrackingNumber ON [Sales].[SalesOrderDetail];
GO

CREATE NONCLUSTERED INDEX IX_SalesOrderDetail_CarrierTrackingNumber
ON [Sales].[SalesOrderDetail] ([CarrierTrackingNumber]);
GO

-- Step 3: Re-run query to verify Index Seek and improved execution plan
SELECT SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, CarrierTrackingNumber
FROM Sales.SalesOrderDetail
WHERE CarrierTrackingNumber = '4911-403C-98';
GO