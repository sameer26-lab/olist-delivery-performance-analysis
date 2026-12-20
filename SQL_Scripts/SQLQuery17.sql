USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [staging].[order_items] AS
SELECT
    [order_id],
    TRY_CONVERT(int, NULLIF(LTRIM(RTRIM([order_item_id])), N'')) AS [order_item_id],
    [product_id],
    [seller_id],
    TRY_CONVERT(datetime2(0), NULLIF(LTRIM(RTRIM([shipping_limit_date])), N''), 120) AS [shipping_limit_date],
    TRY_CONVERT(decimal(18,2), NULLIF(LTRIM(RTRIM([price])), N'')) AS [price],
    TRY_CONVERT(decimal(18,2), NULLIF(LTRIM(RTRIM([freight_value])), N'')) AS [freight_value]
FROM [raw].[order_items_raw];
GO

SELECT
    COUNT(*) AS staging_order_items_rows,
    SUM(CASE WHEN [order_item_id] IS NULL THEN 1 ELSE 0 END) AS missing_order_item_id,
    SUM(CASE WHEN [shipping_limit_date] IS NULL THEN 1 ELSE 0 END) AS missing_shipping_limit_date,
    SUM(CASE WHEN [price] IS NULL THEN 1 ELSE 0 END) AS missing_price,
    SUM(CASE WHEN [freight_value] IS NULL THEN 1 ELSE 0 END) AS missing_freight_value
FROM [staging].[order_items];