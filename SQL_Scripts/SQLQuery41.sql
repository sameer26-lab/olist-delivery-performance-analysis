USE [Olist_Ecommerce_Analysis];
GO

SELECT
    COUNT_BIG(*) AS delivered_orders,
    SUM(CASE WHEN [is_on_time] = 1 THEN 1 ELSE 0 END) AS on_time_orders,
    CAST(
        100.0 * SUM(CASE WHEN [is_on_time] = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT_BIG(*), 0)
        AS decimal(6,2)
    ) AS on_time_percentage,
    SUM(CASE WHEN [is_on_time] = 0 THEN 1 ELSE 0 END) AS late_orders,
    CAST(
        100.0 * SUM(CASE WHEN [is_on_time] = 0 THEN 1 ELSE 0 END)
        / NULLIF(COUNT_BIG(*), 0)
        AS decimal(6,2)
    ) AS late_percentage,
    AVG(CAST([actual_delivery_days] AS decimal(10,2))) AS avg_delivery_days,
    AVG(
        CASE WHEN [delay_days] > 0
             THEN CAST([delay_days] AS decimal(10,2))
        END
    ) AS avg_late_days,
    MAX(CASE WHEN [delay_days] > 0 THEN [delay_days] END) AS max_late_days
FROM [analytics].[fact_delivery];