/*
File: EC_IT143_6.2_fwf_s7_bpe.sql
Author: Blessing Peter Effiong
Date: 2026-12-01
Step 7: Perform a "0 results expected" test using a CTE.
*/

USE [EC_IT143_DA];
GO

WITH FirstNameAudit AS
(
    SELECT
        CustomerID,
        ContactName,
        CASE
            WHEN CHARINDEX(N' ', LTRIM(RTRIM(ContactName))) > 0
                THEN LEFT(LTRIM(RTRIM(ContactName)), CHARINDEX(N' ', LTRIM(RTRIM(ContactName))) - 1)
            ELSE LTRIM(RTRIM(ContactName))
        END AS ExpectedFirstName,
        [dbo].[udf_GetFirstName](ContactName) AS ActualFirstName
    FROM [dbo].[t_w3_schools_customers]
)
SELECT
    CustomerID,
    ContactName,
    ExpectedFirstName,
    ActualFirstName
FROM FirstNameAudit
WHERE ISNULL(ExpectedFirstName, N'') <> ISNULL(ActualFirstName, N'');