USE [Olist_Ecommerce_Analysis];
GO

SELECT
    p.[product_category_name],
    COUNT_BIG(*) AS products_without_translation
FROM [staging].[products] AS p
LEFT JOIN [staging].[category_translation] AS ct
    ON p.[product_category_name] = ct.[product_category_name]
WHERE p.[product_category_name] IS NOT NULL
  AND ct.[product_category_name_english] IS NULL
GROUP BY p.[product_category_name]
ORDER BY p.[product_category_name];