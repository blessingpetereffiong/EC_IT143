/*
File: EC_IT143_6.2_fwf_s5_bpe.sql
Author: Blessing Peter Effiong
Date: 2026-12-01
Step 5: Create a user-defined scalar function.
Purpose: Returns the first name from a full contact name string.
*/

USE [EC_IT143_DA];
GO

CREATE OR ALTER FUNCTION [dbo].[udf_GetFirstName]
(
    @FullName NVARCHAR(200)
)
RETURNS NVARCHAR(200)
AS
BEGIN
    -- Trim leading/trailing spaces and safely handle NULL values
    DECLARE @CleanName NVARCHAR(200) = LTRIM(RTRIM(ISNULL(@FullName, N'')));
    -- Locate the first space separating first and remaining name parts
    DECLARE @SpacePos INT = CHARINDEX(N' ', @CleanName);

    -- Return NULL when no usable text exists
    IF @CleanName = N''
        RETURN NULL;

    -- Return everything before the first space when multiple words exist
    IF @SpacePos > 0
        RETURN LEFT(@CleanName, @SpacePos - 1);

    -- Otherwise return the single-word name as-is
    RETURN @CleanName;
END;
GO