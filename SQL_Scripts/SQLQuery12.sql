USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [staging].[category_translation] AS
SELECT
    [column1] AS [product_category_name],
    [column2] AS [product_category_name_english]
FROM [raw].[category_translation_raw]
WHERE [column1] <> N'product_category_name';
GO

SELECT COUNT(*) AS cleaned_rows
FROM [staging].[category_translation];