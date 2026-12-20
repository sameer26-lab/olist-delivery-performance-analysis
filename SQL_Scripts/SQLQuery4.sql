USE [Olist_Ecommerce_Analysis];
GO

SELECT COUNT(*) AS imported_rows
FROM [raw].[order_items_raw];