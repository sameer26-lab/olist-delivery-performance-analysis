USE [Olist_Ecommerce_Analysis];
GO

SELECT
    c.column_id,
    c.name AS column_name,
    t.name AS data_type
FROM sys.columns AS c
JOIN sys.types AS t
    ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID(N'raw.order_items_raw')
ORDER BY c.column_id;