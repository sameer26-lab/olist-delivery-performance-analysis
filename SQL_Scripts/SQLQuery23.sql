USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [staging].[customers] AS
SELECT
    NULLIF(LTRIM(RTRIM([customer_id])), N'') AS [customer_id],
    NULLIF(LTRIM(RTRIM([customer_unique_id])), N'') AS [customer_unique_id],
    NULLIF(LTRIM(RTRIM([customer_zip_code_prefix])), N'') AS [customer_zip_code_prefix],
    NULLIF(LTRIM(RTRIM([customer_city])), N'') AS [customer_city],
    NULLIF(LTRIM(RTRIM([customer_state])), N'') AS [customer_state]
FROM [raw].[customers_raw];
GO

SELECT
    COUNT(*) AS staging_customer_rows,
    SUM(CASE WHEN [customer_id] IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN [customer_unique_id] IS NULL THEN 1 ELSE 0 END) AS missing_customer_unique_id,
    SUM(CASE WHEN [customer_zip_code_prefix] IS NULL THEN 1 ELSE 0 END) AS missing_zip_prefix,
    SUM(CASE WHEN [customer_city] IS NULL THEN 1 ELSE 0 END) AS missing_customer_city,
    SUM(CASE WHEN [customer_state] IS NULL THEN 1 ELSE 0 END) AS missing_customer_state
FROM [staging].[customers];