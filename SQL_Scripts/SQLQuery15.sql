USE [Olist_Ecommerce_Analysis];
GO

SELECT
    [order_status],
    COUNT(*) AS rows_with_both_dates
FROM [staging].[orders]
WHERE [order_delivered_customer_date] IS NOT NULL
  AND [order_estimated_delivery_date] IS NOT NULL
GROUP BY [order_status]
ORDER BY [order_status];