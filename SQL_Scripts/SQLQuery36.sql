USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [analytics].[dim_order] AS
SELECT
    [order_id],
    [customer_id],
    [order_status],
    [order_purchase_timestamp],
    [order_approved_at],
    [order_delivered_carrier_date],
    [order_delivered_customer_date],
    [order_estimated_delivery_date]
FROM [staging].[orders];
GO

SELECT
    COUNT_BIG(*) AS dim_order_rows,
    COUNT_BIG(DISTINCT [order_id]) AS unique_order_ids,
    SUM(CASE WHEN [customer_id] IS NULL
             THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN [order_purchase_timestamp] IS NULL
             THEN 1 ELSE 0 END) AS missing_purchase_timestamp
FROM [analytics].[dim_order];