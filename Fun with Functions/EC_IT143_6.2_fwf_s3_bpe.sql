/*
File: EC_IT143_6.2_fwf_s3_bpe.sql
Author: Blessing Peter Effiong
Date: 2026-12-01
Step 3: Create an ad hoc SQL query.
*/

USE [EC_IT143_DA];
GO

SELECT
    CustomerID,
    ContactName,
    CASE
        WHEN CHARINDEX(' ', LTRIM(RTRIM(ContactName))) > 0
            THEN LEFT(LTRIM(RTRIM(ContactName)), CHARINDEX(' ', LTRIM(RTRIM(ContactName))) - 1)
        ELSE LTRIM(RTRIM(ContactName))
    END AS FirstName_AdHoc
FROM [dbo].[t_w3_schools_customers];