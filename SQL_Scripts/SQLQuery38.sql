USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [analytics].[fact_order_items] AS
SELECT
    [order_id],
    [order_item_id],
    [product_id],
    [seller_id],
    [shipping_limit_date],
    [price],
    [freight_value]
FROM [staging].[order_items];
GO

SELECT
    COUNT_BIG(*) AS fact_order_item_rows,
    (
        SELECT COUNT_BIG(*)
        FROM
        (
            SELECT [order_id], [order_item_id]
            FROM [analytics].[fact_order_items]
            GROUP BY [order_id], [order_item_id]
        ) AS item_keys
    ) AS unique_order_item_keys,
    SUM(CASE WHEN [product_id] IS NULL THEN 1 ELSE 0 END) AS missing_product_id,
    SUM(CASE WHEN [seller_id] IS NULL THEN 1 ELSE 0 END) AS missing_seller_id,
    SUM(CASE WHEN [price] IS NULL THEN 1 ELSE 0 END) AS missing_price,
    SUM(CASE WHEN [freight_value] IS NULL THEN 1 ELSE 0 END) AS missing_freight_value
FROM [analytics].[fact_order_items];