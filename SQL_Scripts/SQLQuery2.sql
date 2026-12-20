USE [Olist_Ecommerce_Analysis];
GO

SELECT COUNT(*) AS imported_rows
FROM [raw].[orders_raw];