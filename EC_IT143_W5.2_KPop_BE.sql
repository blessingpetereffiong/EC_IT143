/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_KPop_BPE.sql
PURPOSE: Answers four analytical questions for the K-Pop Groups & Companies dataset in SSMS.

MODIFICATION LOG:
Ver      Date        Author                  Description
-----   ----------   ---------------------   --------------------------------------------------------------------
1.0     11/28/2026   Blessing Peter Effiong  1. Built this script for EC IT143 Deliverable 5.2

RUNTIME: 
0m 1s

NOTES: 
This script queries dbo.kpop_Groups and dbo.Kpop_Companies to analyze entertainment company group counts,
member retention, debut trends, and active group lineup sizes across K-Pop groups.
******************************************************************************************************************/

-- Q1: Which entertainment companies manage the most K-Pop groups in the dataset, and how many of their groups are currently active?
-- A1: (Question Author: Blessing Peter Effiong) Joining dbo.Kpop_Companies and dbo.kpop_Groups using TRY_CAST safely handles non-numeric CompanyID text values and counts total and active groups per company.
SELECT
    c.Company,
    COUNT(g.Name) AS TotalGroups,
    SUM(CASE WHEN g.Active = 'Yes' THEN 1 ELSE 0 END) AS ActiveGroups
FROM dbo.Kpop_Companies AS c
INNER JOIN dbo.kpop_Groups AS g
    ON c.CompanyID = TRY_CAST(g.CompanyID AS SMALLINT)
GROUP BY c.Company
ORDER BY TotalGroups DESC, c.Company ASC;
GO

-- Q2: Which K-Pop groups have experienced member departures (where current Members is fewer than OrigMemb), ordered by the largest drop?
-- A2: (Question Author: Blessing Peter Effiong) Filtering dbo.kpop_Groups where Members < OrigMemb highlights groups that lost members since debut.
SELECT
    Name AS GroupName,
    Company,
    Gender,
    OrigMemb AS OriginalMembers,
    Members AS CurrentMembers,
    (OrigMemb - Members) AS MembersLost
FROM dbo.kpop_Groups
WHERE Members < OrigMemb
ORDER BY MembersLost DESC, Name ASC;
GO

-- Q3: How many K-Pop groups debuted each year, broken down by Gender, and what is the average current member size per debut year?
-- A3: (Question Author: Blessing Peter Effiong) Grouping dbo.kpop_Groups by debut year and gender shows annual debut volume and average lineup size.
SELECT
    YEAR(DebutDate) AS DebutYear,
    Gender,
    COUNT(*) AS GroupCount,
    AVG(CAST(Members AS DECIMAL(5,2))) AS AvgCurrentMembers
FROM dbo.kpop_Groups
WHERE DebutDate IS NOT NULL
GROUP BY YEAR(DebutDate), Gender
ORDER BY DebutYear DESC, Gender ASC;
GO

-- Q4: For each entertainment company in Kpop_Companies, how many active groups does it manage, and how does the average current group size (Members) compare with the average original lineup size (OrigMemb)? Sort the companies from the most active groups to the fewest.
-- A4: (Question Author: Nathaniel Neyor, II) Joining dbo.Kpop_Companies and dbo.kpop_Groups, filtering for active groups, and aggregating current vs. original member counts reveals lineup retention by agency.
SELECT
    c.Company,
    COUNT(g.Name) AS ActiveGroupCount,
    AVG(CAST(g.OrigMemb AS DECIMAL(5,2))) AS AvgOriginalLineupSize,
    AVG(CAST(g.Members AS DECIMAL(5,2))) AS AvgCurrentGroupSize
FROM dbo.Kpop_Companies AS c
INNER JOIN dbo.kpop_Groups AS g
    ON c.CompanyID = TRY_CAST(g.CompanyID AS SMALLINT)
WHERE g.Active = 'Yes'
GROUP BY c.Company
ORDER BY ActiveGroupCount DESC, c.Company ASC;
GO