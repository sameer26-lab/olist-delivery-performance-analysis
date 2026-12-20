USE [Olist_Ecommerce_Analysis];
GO

WITH order_category AS
(
    SELECT DISTINCT
        f.[order_id],
        f.[is_on_time],
        f.[actual_delivery_days],
        COALESCE(
            NULLIF(p.[product_category_name_english], N''),
            NULLIF(p.[product_category_name], N''),
            N'Uncategorized'
        ) AS category_name
    FROM [analytics].[fact_delivery] AS f
    JOIN [analytics].[fact_order_items] AS oi
        ON f.[order_id] = oi.[order_id]
    JOIN [analytics].[dim_product] AS p
        ON oi.[product_id] = p.[product_id]
)
SELECT
    category_name,
    COUNT_BIG(*) AS orders_with_category,
    SUM(CASE WHEN [is_on_time] = 1 THEN 1 ELSE 0 END) AS on_time_orders,
    SUM(CASE WHEN [is_on_time] = 0 THEN 1 ELSE 0 END) AS late_orders,
    CAST(
        100.0 * SUM(CASE WHEN [is_on_time] = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT_BIG(*), 0)
        AS decimal(6,2)
    ) AS on_time_percentage,
    AVG(CAST([actual_delivery_days] AS decimal(10,2)))
        AS avg_delivery_days
FROM order_category
GROUP BY category_name
HAVING COUNT_BIG(*) >= 100
ORDER BY orders_with_category DESC;