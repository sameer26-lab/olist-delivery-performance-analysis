USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [analytics].[fact_delivery] AS
SELECT
    [order_id],
    [customer_id],
    [order_purchase_timestamp],
    [order_delivered_customer_date],
    [order_estimated_delivery_date],
    DATEDIFF(
        DAY,
        [order_purchase_timestamp],
        [order_delivered_customer_date]
    ) AS actual_delivery_days,
    DATEDIFF(
        DAY,
        [order_estimated_delivery_date],
        [order_delivered_customer_date]
    ) AS delay_days,
    CASE
        WHEN [order_delivered_customer_date]
             <= [order_estimated_delivery_date] THEN 1
        ELSE 0
    END AS is_on_time
FROM [staging].[orders]
WHERE [order_status] = N'delivered'
  AND [order_delivered_customer_date] IS NOT NULL
  AND [order_estimated_delivery_date] IS NOT NULL;
GO

SELECT
    COUNT_BIG(*) AS fact_delivery_rows,
    COUNT_BIG(DISTINCT [order_id]) AS unique_delivery_orders,
    SUM(CASE WHEN [is_on_time] = 1 THEN 1 ELSE 0 END) AS on_time_orders,
    SUM(CASE WHEN [is_on_time] = 0 THEN 1 ELSE 0 END) AS late_orders
FROM [analytics].[fact_delivery];