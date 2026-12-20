USE [Olist_Ecommerce_Analysis];
GO

WITH review_by_order AS
(
    SELECT
        [order_id],
        AVG(CAST([review_score] AS decimal(5,2))) AS order_avg_review_score,
        COUNT_BIG(*) AS review_rows
    FROM [staging].[reviews]
    WHERE [review_score] IS NOT NULL
    GROUP BY [order_id]
)
SELECT
    CASE
        WHEN f.[is_on_time] = 1 THEN 'On time or early'
        ELSE 'Late'
    END AS delivery_group,
    COUNT_BIG(*) AS delivered_orders,
    SUM(CASE WHEN r.[order_id] IS NOT NULL THEN 1 ELSE 0 END)
        AS orders_with_review,
    CAST(
        100.0 * SUM(CASE WHEN r.[order_id] IS NOT NULL THEN 1 ELSE 0 END)
        / NULLIF(COUNT_BIG(*), 0)
        AS decimal(6,2)
    ) AS review_coverage_percentage,
    CAST(AVG(r.order_avg_review_score) AS decimal(5,2))
        AS avg_review_score_per_order,
    SUM(COALESCE(r.review_rows, 0)) AS review_rows
FROM [analytics].[fact_delivery] AS f
LEFT JOIN review_by_order AS r
    ON f.[order_id] = r.[order_id]
GROUP BY
    CASE
        WHEN f.[is_on_time] = 1 THEN 'On time or early'
        ELSE 'Late'
    END
ORDER BY
    CASE
        WHEN CASE WHEN f.[is_on_time] = 1 THEN 'On time or early'
                  ELSE 'Late' END = 'On time or early' THEN 1
        ELSE 2
    END;