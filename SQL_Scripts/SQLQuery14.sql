USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [staging].[orders] AS
SELECT
    [order_id],
    [customer_id],
    [order_status],
    TRY_CONVERT(datetime2(0), NULLIF(LTRIM(RTRIM([order_purchase_timestamp])), N''), 120) AS [order_purchase_timestamp],
    TRY_CONVERT(datetime2(0), NULLIF(LTRIM(RTRIM([order_approved_at])), N''), 120) AS [order_approved_at],
    TRY_CONVERT(datetime2(0), NULLIF(LTRIM(RTRIM([order_delivered_carrier_date])), N''), 120) AS [order_delivered_carrier_date],
    TRY_CONVERT(datetime2(0), NULLIF(LTRIM(RTRIM([order_delivered_customer_date])), N''), 120) AS [order_delivered_customer_date],
    TRY_CONVERT(datetime2(0), NULLIF(LTRIM(RTRIM([order_estimated_delivery_date])), N''), 120) AS [order_estimated_delivery_date]
FROM [raw].[orders_raw];
GO

SELECT
    COUNT(*) AS staging_order_rows,
    SUM(CASE
        WHEN [order_delivered_customer_date] IS NOT NULL
         AND [order_estimated_delivery_date] IS NOT NULL
        THEN 1 ELSE 0
    END) AS valid_delivery_date_rows
FROM [staging].[orders];