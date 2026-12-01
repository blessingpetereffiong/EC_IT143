/*
File: EC_IT143_6.2_fwf_s8_bpe.sql
Author: Blessing Peter Effiong
Date: 2026-12-01
Step 8: Ask the next question and create the last name scalar function.
Question: How do I extract the last name from ContactName in dbo.t_w3_schools_customers?
*/

USE [EC_IT143_DA];
GO

CREATE OR ALTER FUNCTION [dbo].[udf_GetLastName]
(
    @FullName NVARCHAR(200)
)
RETURNS NVARCHAR(200)
AS
BEGIN
    -- Trim leading/trailing spaces and safely handle NULL values
    DECLARE @CleanName NVARCHAR(200) = LTRIM(RTRIM(ISNULL(@FullName, N'')));
    -- Reverse string to find the last word cleanly
    DECLARE @ReversedName NVARCHAR(200) = REVERSE(@CleanName);
    DECLARE @SpacePos INT = CHARINDEX(N' ', @ReversedName);

    -- Return NULL when no usable text exists
    IF @CleanName = N''
        RETURN NULL;

    -- Return the reversed slice before the first space when multiple words exist
    IF @SpacePos > 0
        RETURN REVERSE(LEFT(@ReversedName, @SpacePos - 1));

    -- Otherwise return the single-word name as-is
    RETURN @CleanName;
END;
GO

SELECT TOP (10)
    CustomerID,
    ContactName,
    [dbo].[udf_GetFirstName](ContactName) AS FirstName,
    [dbo].[udf_GetLastName](ContactName) AS LastName
FROM [dbo].[t_w3_schools_customers];