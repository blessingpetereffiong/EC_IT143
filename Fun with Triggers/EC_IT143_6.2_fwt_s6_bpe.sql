/*
File: EC_IT143_6.2_fwt_s6_bpe.sql
Author: Blessing Peter Effiong
Date: 2026-12-01
Step 6: Ask the next question and create the LastModifiedBy trigger.
Question: How do I set "last modified by" to the server user on update?
*/

USE [EC_IT143_DA];
GO

CREATE OR ALTER TRIGGER [dbo].[trg_t_w3_schools_customers_LastModifiedBy]
ON [dbo].[t_w3_schools_customers]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Prevent infinite recursion when RECURSIVE_TRIGGERS is ON
    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    -- Record the current SQL Server session login for rows modified by this UPDATE
    UPDATE tgt
    SET tgt.LastModifiedBy = SUSER_NAME()
    FROM [dbo].[t_w3_schools_customers] AS tgt
    INNER JOIN inserted AS ins
        ON tgt.CustomerID = ins.CustomerID;
END;
GO

DECLARE @TestID INT = (SELECT TOP (1) CustomerID FROM [dbo].[t_w3_schools_customers]);
DECLARE @OriginalContact NVARCHAR(100) = (SELECT ContactName FROM [dbo].[t_w3_schools_customers] WHERE CustomerID = @TestID);

-- Trigger an UPDATE and check both audit columns
UPDATE [dbo].[t_w3_schools_customers]
SET ContactName = @OriginalContact
WHERE CustomerID = @TestID;

SELECT
    CustomerID,
    ContactName,
    LastModifiedDate,
    LastModifiedBy
FROM [dbo].[t_w3_schools_customers]
WHERE CustomerID = @TestID;