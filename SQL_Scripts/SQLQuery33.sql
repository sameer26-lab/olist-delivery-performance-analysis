USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [analytics].[dim_product] AS
SELECT
    p.[product_id],
    p.[product_category_name],
    ct.[product_category_name_english],
    p.[product_name_lenght] AS [product_name_length],
    p.[product_description_lenght] AS [product_description_length],
    p.[product_photos_qty],
    p.[product_weight_g],
    p.[product_length_cm],
    p.[product_height_cm],
    p.[product_width_cm]
FROM [staging].[products] AS p
LEFT JOIN [staging].[category_translation] AS ct
    ON p.[product_category_name] = ct.[product_category_name];
GO

SELECT
    COUNT_BIG(*) AS dim_product_rows,
    COUNT_BIG(DISTINCT [product_id]) AS unique_product_ids,
    SUM(CASE WHEN [product_category_name] IS NULL
             THEN 1 ELSE 0 END) AS missing_source_category,
    SUM(CASE WHEN [product_category_name] IS NOT NULL
                  AND [product_category_name_english] IS NULL
             THEN 1 ELSE 0 END) AS untranslated_nonnull_category
FROM [analytics].[dim_product];