USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [analytics].[dim_customer] AS
SELECT
    [customer_id],
    [customer_unique_id],
    [customer_zip_code_prefix],
    [customer_city],
    [customer_state]
FROM [staging].[customers];
GO

SELECT
    COUNT_BIG(*) AS dim_customer_rows,
    COUNT_BIG(DISTINCT [customer_id]) AS unique_customer_ids,
    SUM(CASE WHEN [customer_id] IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN [customer_zip_code_prefix] IS NULL THEN 1 ELSE 0 END) AS missing_zip_prefix,
    SUM(CASE WHEN [customer_city] IS NULL THEN 1 ELSE 0 END) AS missing_city,
    SUM(CASE WHEN [customer_state] IS NULL THEN 1 ELSE 0 END) AS missing_state
FROM [analytics].[dim_customer];