/*
File: EC_IT143_6.2_fwt_s3_bpe.sql
Author: Blessing Peter Effiong
Date: 2026-12-01
Step 3: Research and test a solution.
References:
- https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql
- https://learn.microsoft.com/en-us/sql/t-sql/functions/sysdatetime-transact-sql
- https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-name-transact-sql
*/

USE [EC_IT143_DA];
GO

SELECT
    SYSDATETIME() AS SampleModifiedDate,
    SUSER_NAME() AS SampleModifiedBy;