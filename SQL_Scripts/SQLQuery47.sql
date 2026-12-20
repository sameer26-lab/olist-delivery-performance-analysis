USE [Olist_Ecommerce_Analysis];
GO

WITH order_basket AS
(
    SELECT
        [order_id],
        COUNT_BIG(*) AS item_count,
        SUM([price]) AS order_item_value,
        SUM([freight_value]) AS order_freight_value
    FROM [analytics].[fact_order_items]
    GROUP BY [order_id]
),
delivery_baskets AS
(
    SELECT
        f.[order_id],
        f.[is_on_time],
        f.[actual_delivery_days],
        b.[item_count],
        CASE
            WHEN b.[item_count] IS NULL THEN 'No item rows'
            WHEN b.[item_count] = 1 THEN '1 item'
            WHEN b.[item_count] BETWEEN 2 AND 3 THEN '2-3 items'
            ELSE '4+ items'
        END AS basket_size,
        CAST(
            100.0 * b.[order_freight_value]
            / NULLIF(b.[order_item_value], 0)
            AS decimal(10,2)
        ) AS freight_share_percentage
    FROM [analytics].[fact_delivery] AS f
    LEFT JOIN order_basket AS b
        ON f.[order_id] = b.[order_id]
)
SELECT
    basket_size,
    COUNT_BIG(*) AS delivered_orders,
    SUM(CASE WHEN [is_on_time] = 1 THEN 1 ELSE 0 END) AS on_time_orders,
    SUM(CASE WHEN [is_on_time] = 0 THEN 1 ELSE 0 END) AS late_orders,
    CAST(
        100.0 * SUM(CASE WHEN [is_on_time] = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT_BIG(*), 0)
        AS decimal(6,2)
    ) AS on_time_percentage,
    AVG(CAST([actual_delivery_days] AS decimal(10,2)))
        AS avg_delivery_days,
    AVG([freight_share_percentage]) AS avg_freight_share_percentage
FROM delivery_baskets
GROUP BY basket_size
ORDER BY
    CASE basket_size
        WHEN '1 item' THEN 1
        WHEN '2-3 items' THEN 2
        WHEN '4+ items' THEN 3
        ELSE 4
    END;