SELECT
    COUNT(*) AS Delivered_Orders,

    SUM(is_on_time) AS On_Time_Orders,

    COUNT(*) - SUM(is_on_time) AS Late_Orders,

    CAST(
        100.0 * SUM(is_on_time) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS On_Time_Delivery_Rate_Percent,

    CAST(
        AVG(CAST(actual_delivery_days AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS Average_Actual_Delivery_Days

FROM analytics.fact_delivery;