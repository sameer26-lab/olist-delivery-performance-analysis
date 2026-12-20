USE [Olist_Ecommerce_Analysis];
GO

SELECT 'category_translation' AS view_name, COUNT_BIG(*) AS row_count FROM [staging].[category_translation]
UNION ALL
SELECT 'orders', COUNT_BIG(*) FROM [staging].[orders]
UNION ALL
SELECT 'order_items', COUNT_BIG(*) FROM [staging].[order_items]
UNION ALL
SELECT 'payments', COUNT_BIG(*) FROM [staging].[payments]
UNION ALL
SELECT 'reviews', COUNT_BIG(*) FROM [staging].[reviews]
UNION ALL
SELECT 'customers', COUNT_BIG(*) FROM [staging].[customers]
UNION ALL
SELECT 'products', COUNT_BIG(*) FROM [staging].[products]
UNION ALL
SELECT 'sellers', COUNT_BIG(*) FROM [staging].[sellers]
UNION ALL
SELECT 'geolocation', COUNT_BIG(*) FROM [staging].[geolocation];