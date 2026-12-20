USE [Olist_Ecommerce_Analysis];
GO

SELECT
    d.[calendar_year],
    d.[month_number],
    d.[year_month],
    COUNT_BIG(*) AS delivered_orders,
    SUM(CASE WHEN f.[is_on_time] = 1 THEN 1 ELSE 0 END) AS on_time_orders,
    SUM(CASE WHEN f.[is_on_time] = 0 THEN 1 ELSE 0 END) AS late_orders,
    CAST(
        100.0 * SUM(CASE WHEN f.[is_on_time] = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT_BIG(*), 0)
        AS decimal(6,2)
    ) AS on_time_percentage,
    AVG(CAST(f.[actual_delivery_days] AS decimal(10,2))) AS avg_delivery_days
FROM [analytics].[fact_delivery] AS f
JOIN [analytics].[dim_date] AS d
    ON d.[calendar_date] = CAST(f.[order_purchase_timestamp] AS date)
GROUP BY
    d.[calendar_year],
    d.[month_number],
    d.[year_month]
ORDER BY
    d.[calendar_year],
    d.[month_number];