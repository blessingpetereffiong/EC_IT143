/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_KDrama_BPE.sql
PURPOSE: Answers four analytical questions for the K-Drama Shows & Reviews dataset in SSMS.

MODIFICATION LOG:
Ver      Date        Author                  Description
-----   ----------   ---------------------   --------------------------------------------------------------------
1.0     11/28/2026   Blessing Peter Effiong  1. Built this script for EC IT143 Deliverable 5.2

RUNTIME: 
0m 1s

NOTES: 
This script queries dbo.KDrama_Shows and dbo.KDrama_Reviews to evaluate network performance, release year trends,
content rating comparisons, and top-reviewed dramas.
******************************************************************************************************************/

-- Q1: Which original networks (org_net) have produced the most K-Dramas in the dataset, and what is their average popularity (pop) score?
-- A1: (Question Author: Blessing Peter Effiong) Grouping dbo.KDrama_Shows by original network reveals show volume alongside average popularity.
SELECT
    org_net AS OriginalNetwork,
    COUNT(kdrama_id) AS TotalShows,
    AVG(CAST(pop AS DECIMAL(10,2))) AS AvgPopularity
FROM dbo.KDrama_Shows
WHERE org_net IS NOT NULL
GROUP BY org_net
ORDER BY TotalShows DESC, AvgPopularity DESC;
GO

-- Q2: How many K-Dramas were released each year, and what are their average episode count (tot_eps) and average popularity score (pop)?
-- A2: (Question Author: Blessing Peter Effiong) Grouping dbo.KDrama_Shows by release year tracks annual drama output, episode lengths, and popularity trends over time.
SELECT
    year AS ReleaseYear,
    COUNT(kdrama_id) AS TotalDramas,
    AVG(CAST(tot_eps AS DECIMAL(5,2))) AS AvgEpisodes,
    AVG(CAST(pop AS DECIMAL(10,2))) AS AvgPopularity
FROM dbo.KDrama_Shows
WHERE year IS NOT NULL
GROUP BY year
ORDER BY ReleaseYear DESC;
GO

-- Q3: How do average story_score, acting_cast_score, and music_score compare across different content ratings (content_rt)?
-- A3: (Question Author: Blessing Peter Effiong) Grouping joined show and review records by content rating compares category scores across age ratings.
SELECT
    s.content_rt AS ContentRating,
    COUNT(r.user_id) AS TotalReviews,
    AVG(CAST(r.story_score AS DECIMAL(4,2))) AS AvgStoryScore,
    AVG(CAST(r.acting_cast_score AS DECIMAL(4,2))) AS AvgActingScore,
    AVG(CAST(r.music_score AS DECIMAL(4,2))) AS AvgMusicScore
FROM dbo.KDrama_Shows AS s
INNER JOIN dbo.KDrama_Reviews AS r
    ON LTRIM(RTRIM(s.drama_name)) = LTRIM(RTRIM(r.title))
WHERE s.content_rt IS NOT NULL
GROUP BY s.content_rt
ORDER BY TotalReviews DESC;
GO

-- Q4: Among K-dramas with at least ten user reviews, which five have the highest average overall_score, and how do their average story_score and acting_cast_score compare?
-- A4: (Question Author: Nathaniel Neyor, II) Joining dbo.KDrama_Shows and dbo.KDrama_Reviews on the cleaned drama title and filtering with HAVING COUNT(*) >= 10 identifies the top 5 highest-rated dramas and compares their component scores.
SELECT TOP 5
    s.drama_name AS DramaTitle,
    s.year AS ReleaseYear,
    s.org_net AS OriginalNetwork,
    COUNT(*) AS ReviewCount,
    AVG(CAST(r.overall_score AS DECIMAL(4,2))) AS AvgOverallScore,
    AVG(CAST(r.story_score AS DECIMAL(4,2))) AS AvgStoryScore,
    AVG(CAST(r.acting_cast_score AS DECIMAL(4,2))) AS AvgActingScore
FROM dbo.KDrama_Shows AS s
INNER JOIN dbo.KDrama_Reviews AS r
    ON LTRIM(RTRIM(s.drama_name)) = LTRIM(RTRIM(r.title))
GROUP BY
    s.drama_name,
    s.year,
    s.org_net
HAVING COUNT(*) >= 10
ORDER BY AvgOverallScore DESC, ReviewCount DESC;
GO