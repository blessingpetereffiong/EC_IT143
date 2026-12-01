/*
File: EC_IT143_6.2_fwt_s5_bpe.sql
Author: Blessing Peter Effiong
Date: 2026-12-01
Step 5: Test results to see if they are as expected.
*/

USE [EC_IT143_DA];
GO

DECLARE @TestID INT = (SELECT TOP (1) CustomerID FROM [dbo].[t_w3_schools_customers]);
DECLARE @OriginalCity NVARCHAR(100) = (SELECT City FROM [dbo].[t_w3_schools_customers] WHERE CustomerID = @TestID);

-- Perform an UPDATE so the AFTER UPDATE trigger fires
UPDATE [dbo].[t_w3_schools_customers]
SET City = @OriginalCity
WHERE CustomerID = @TestID;

-- Verify LastModifiedDate was populated on the updated row
SELECT
    CustomerID,
    ContactName,
    City,
    LastModifiedDate,
    LastModifiedBy
FROM [dbo].[t_w3_schools_customers]
WHERE CustomerID = @TestID;