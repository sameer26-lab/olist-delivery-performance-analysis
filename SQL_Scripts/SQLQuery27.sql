USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [staging].[sellers] AS
SELECT
    NULLIF(LTRIM(RTRIM([seller_id])), N'') AS [seller_id],
    NULLIF(LTRIM(RTRIM([seller_zip_code_prefix])), N'') AS [seller_zip_code_prefix],
    NULLIF(LTRIM(RTRIM([seller_city])), N'') AS [seller_city],
    NULLIF(LTRIM(RTRIM([seller_state])), N'') AS [seller_state]
FROM [raw].[sellers_raw];
GO

SELECT
    COUNT(*) AS staging_seller_rows,
    SUM(CASE WHEN [seller_id] IS NULL THEN 1 ELSE 0 END) AS missing_seller_id,
    SUM(CASE WHEN [seller_zip_code_prefix] IS NULL THEN 1 ELSE 0 END) AS missing_zip_prefix,
    SUM(CASE WHEN [seller_city] IS NULL THEN 1 ELSE 0 END) AS missing_seller_city,
    SUM(CASE WHEN [seller_state] IS NULL THEN 1 ELSE 0 END) AS missing_seller_state
FROM [staging].[sellers];