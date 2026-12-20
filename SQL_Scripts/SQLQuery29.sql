USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [staging].[geolocation] AS
SELECT
    NULLIF(LTRIM(RTRIM([geolocation_zip_code_prefix])), N'') AS [geolocation_zip_code_prefix],
    TRY_CONVERT(decimal(18,15), NULLIF(LTRIM(RTRIM([geolocation_lat])), N'')) AS [geolocation_lat],
    TRY_CONVERT(decimal(18,15), NULLIF(LTRIM(RTRIM([geolocation_lng])), N'')) AS [geolocation_lng],
    NULLIF(LTRIM(RTRIM([geolocation_city])), N'') AS [geolocation_city],
    NULLIF(LTRIM(RTRIM([geolocation_state])), N'') AS [geolocation_state]
FROM [raw].[geolocation_raw];
GO

SELECT
    COUNT(*) AS staging_geolocation_rows,
    SUM(CASE WHEN [geolocation_zip_code_prefix] IS NULL THEN 1 ELSE 0 END) AS missing_zip_prefix,
    SUM(CASE WHEN [geolocation_lat] IS NULL THEN 1 ELSE 0 END) AS missing_latitude,
    SUM(CASE WHEN [geolocation_lng] IS NULL THEN 1 ELSE 0 END) AS missing_longitude,
    SUM(CASE WHEN [geolocation_city] IS NULL THEN 1 ELSE 0 END) AS missing_city,
    SUM(CASE WHEN [geolocation_state] IS NULL THEN 1 ELSE 0 END) AS missing_state
FROM [staging].[geolocation];
