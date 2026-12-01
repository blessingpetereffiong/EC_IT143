/*
File: EC_IT143_6.2_fwt_s4_bpe.sql
Author: Blessing Peter Effiong
Date: 2026-12-01
Step 4: Create an after-update trigger.
Purpose: Automatically sets LastModifiedDate whenever rows in dbo.t_w3_schools_customers are updated.
*/

USE [EC_IT143_DA];
GO

CREATE OR ALTER TRIGGER [dbo].[trg_t_w3_schools_customers_LastModifiedDate]
ON [dbo].[t_w3_schools_customers]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Prevent infinite recursion when RECURSIVE_TRIGGERS is ON
    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    UPDATE tgt
    SET tgt.LastModifiedDate = SYSDATETIME()
    FROM [dbo].[t_w3_schools_customers] AS tgt
    INNER JOIN inserted AS ins
        ON tgt.CustomerID = ins.CustomerID;
END;
GO