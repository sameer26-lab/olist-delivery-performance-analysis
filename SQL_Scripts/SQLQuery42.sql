USE [Olist_Ecommerce_Analysis];
GO

WITH delivery_buckets AS
(
    SELECT
        CASE
            WHEN [is_on_time] = 1 THEN 1
            WHEN [delay_days] <= 0 THEN 2
            WHEN [delay_days] <= 7 THEN 3
            WHEN [delay_days] <= 14 THEN 4
            WHEN [delay_days] <= 30 THEN 5
            ELSE 6
        END AS bucket_order,
        CASE
            WHEN [is_on_time] = 1 THEN 'On time or early'
            WHEN [delay_days] <= 0 THEN 'Late, same calendar day'
            WHEN [delay_days] <= 7 THEN '1-7 days late'
            WHEN [delay_days] <= 14 THEN '8-14 days late'
            WHEN [delay_days] <= 30 THEN '15-30 days late'
            ELSE 'More than 30 days late'
        END AS delivery_bucket,
        [delay_days]
    FROM [analytics].[fact_delivery]
)
SELECT
    delivery_bucket,
    COUNT_BIG(*) AS order_count,
    CAST(
        100.0 * COUNT_BIG(*)
        / NULLIF((SELECT COUNT_BIG(*) FROM [analytics].[fact_delivery]), 0)
        AS decimal(6,2)
    ) AS percentage_of_delivered_orders,
    AVG(CAST([delay_days] AS decimal(10,2))) AS avg_delay_days
FROM delivery_buckets
GROUP BY bucket_order, delivery_bucket
ORDER BY bucket_order;