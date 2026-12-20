USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [staging].[products] AS
SELECT
    [product_id],
    NULLIF(LTRIM(RTRIM([product_category_name])), N'') AS [product_category_name],
    TRY_CONVERT(int, NULLIF(LTRIM(RTRIM([product_name_lenght])), N'')) AS [product_name_lenght],
    TRY_CONVERT(int, NULLIF(LTRIM(RTRIM([product_description_lenght])), N'')) AS [product_description_lenght],
    TRY_CONVERT(int, NULLIF(LTRIM(RTRIM([product_photos_qty])), N'')) AS [product_photos_qty],
    TRY_CONVERT(int, NULLIF(LTRIM(RTRIM([product_weight_g])), N'')) AS [product_weight_g],
    TRY_CONVERT(int, NULLIF(LTRIM(RTRIM([product_length_cm])), N'')) AS [product_length_cm],
    TRY_CONVERT(int, NULLIF(LTRIM(RTRIM([product_height_cm])), N'')) AS [product_height_cm],
    TRY_CONVERT(int, NULLIF(LTRIM(RTRIM([product_width_cm])), N'')) AS [product_width_cm]
FROM [raw].[products_raw];
GO

SELECT
    COUNT(*) AS staging_product_rows,
    SUM(CASE WHEN [product_category_name] IS NULL THEN 1 ELSE 0 END) AS missing_product_category,
    SUM(CASE WHEN [product_name_lenght] IS NULL THEN 1 ELSE 0 END) AS missing_name_length,
    SUM(CASE WHEN [product_description_lenght] IS NULL THEN 1 ELSE 0 END) AS missing_description_length,
    SUM(CASE WHEN [product_photos_qty] IS NULL THEN 1 ELSE 0 END) AS missing_photos_qty,
    SUM(CASE WHEN [product_weight_g] IS NULL THEN 1 ELSE 0 END) AS missing_weight,
    SUM(CASE WHEN [product_length_cm] IS NULL THEN 1 ELSE 0 END) AS missing_length,
    SUM(CASE WHEN [product_height_cm] IS NULL THEN 1 ELSE 0 END) AS missing_height,
    SUM(CASE WHEN [product_width_cm] IS NULL THEN 1 ELSE 0 END) AS missing_width
FROM [staging].[products];