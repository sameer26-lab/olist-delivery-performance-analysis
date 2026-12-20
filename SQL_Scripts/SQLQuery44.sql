USE [Olist_Ecommerce_Analysis];
GO

SELECT
    c.[customer_state] AS destination_state,
    COUNT_BIG(*) AS delivered_orders,
    SUM(CASE WHEN f.[is_on_time] = 1 THEN 1 ELSE 0 END) AS on_time_orders,
    SUM(CASE WHEN f.[is_on_time] = 0 THEN 1 ELSE 0 END) AS late_orders,
    CAST(
        100.0 * SUM(CASE WHEN f.[is_on_time] = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT_BIG(*), 0)
        AS decimal(6,2)
    ) AS on_time_percentage,
    AVG(CAST(f.[actual_delivery_days] AS decimal(10,2))) AS avg_delivery_days,
    AVG(
        CASE WHEN f.[delay_days] > 0
             THEN CAST(f.[delay_days] AS decimal(10,2))
        END
    ) AS avg_late_days
FROM [analytics].[fact_delivery] AS f
JOIN [analytics].[dim_customer] AS c
    ON f.[customer_id] = c.[customer_id]
GROUP BY c.[customer_state]
ORDER BY delivered_orders DESC;