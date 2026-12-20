USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [analytics].[dim_seller] AS
WITH geo_by_zip AS
(
    SELECT
        [geolocation_zip_code_prefix],
        AVG([geolocation_lat]) AS seller_zip_latitude,
        AVG([geolocation_lng]) AS seller_zip_longitude
    FROM [staging].[geolocation]
    WHERE [geolocation_lat] IS NOT NULL
      AND [geolocation_lng] IS NOT NULL
    GROUP BY [geolocation_zip_code_prefix]
)
SELECT
    s.[seller_id],
    s.[seller_zip_code_prefix],
    s.[seller_city],
    s.[seller_state],
    g.seller_zip_latitude,
    g.seller_zip_longitude
FROM [staging].[sellers] AS s
LEFT JOIN geo_by_zip AS g
    ON s.[seller_zip_code_prefix] = g.[geolocation_zip_code_prefix];
GO

SELECT
    COUNT_BIG(*) AS dim_seller_rows,
    COUNT_BIG(DISTINCT [seller_id]) AS unique_seller_ids,
    SUM(CASE WHEN [seller_zip_latitude] IS NULL
             THEN 1 ELSE 0 END) AS sellers_missing_latitude,
    SUM(CASE WHEN [seller_zip_longitude] IS NULL
             THEN 1 ELSE 0 END) AS sellers_missing_longitude
FROM [analytics].[dim_seller];