/*
File: EC_IT143_6.2_fwf_s4_bpe.sql
Author: Blessing Peter Effiong
Date: 2026-12-01
Step 4: Research and test a solution.
Reference: https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
*/

USE [EC_IT143_DA];
GO

DECLARE @Input1 NVARCHAR(100) = N'  Maria Anders  ';
DECLARE @Input2 NVARCHAR(100) = N'Cher';
DECLARE @Input3 NVARCHAR(100) = N'   ';

SELECT
    @Input1 AS RawName,
    CASE
        WHEN LTRIM(RTRIM(@Input1)) = N'' THEN NULL
        WHEN CHARINDEX(N' ', LTRIM(RTRIM(@Input1))) > 0
            THEN LEFT(LTRIM(RTRIM(@Input1)), CHARINDEX(N' ', LTRIM(RTRIM(@Input1))) - 1)
        ELSE LTRIM(RTRIM(@Input1))
    END AS FirstNameResult
UNION ALL
SELECT
    @Input2,
    CASE
        WHEN LTRIM(RTRIM(@Input2)) = N'' THEN NULL
        WHEN CHARINDEX(N' ', LTRIM(RTRIM(@Input2))) > 0
            THEN LEFT(LTRIM(RTRIM(@Input2)), CHARINDEX(N' ', LTRIM(RTRIM(@Input2))) - 1)
        ELSE LTRIM(RTRIM(@Input2))
    END
UNION ALL
SELECT
    @Input3,
    CASE
        WHEN LTRIM(RTRIM(@Input3)) = N'' THEN NULL
        WHEN CHARINDEX(N' ', LTRIM(RTRIM(@Input3))) > 0
            THEN LEFT(LTRIM(RTRIM(@Input3)), CHARINDEX(N' ', LTRIM(RTRIM(@Input3))) - 1)
        ELSE LTRIM(RTRIM(@Input3))
    END;