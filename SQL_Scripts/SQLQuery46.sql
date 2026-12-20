USE [Olist_Ecommerce_Analysis];
GO

WITH payment_profile AS
(
    SELECT
        [order_id],
        CASE
            WHEN COUNT(DISTINCT [payment_type]) = 1
                THEN MAX([payment_type])
            WHEN COUNT(DISTINCT [payment_type]) > 1
                THEN N'Multiple payment types'
            ELSE N'Unknown'
        END AS payment_method_group,
        MAX([payment_installments]) AS max_installments
    FROM [staging].[payments]
    GROUP BY [order_id]
),
delivery_payment AS
(
    SELECT
        f.[order_id],
        f.[is_on_time],
        f.[actual_delivery_days],
        COALESCE(p.payment_method_group, N'No payment record')
            AS payment_method_group,
        CASE
            WHEN p.max_installments IS NULL THEN 'Unknown'
            WHEN p.max_installments = 1 THEN '1 installment'
            WHEN p.max_installments BETWEEN 2 AND 6
                THEN '2-6 installments'
            ELSE '7+ installments'
        END AS installment_band
    FROM [analytics].[fact_delivery] AS f
    LEFT JOIN payment_profile AS p
        ON f.[order_id] = p.[order_id]
)
SELECT
    payment_method_group,
    installment_band,
    COUNT_BIG(*) AS delivered_orders,
    SUM(CASE WHEN [is_on_time] = 1 THEN 1 ELSE 0 END) AS on_time_orders,
    SUM(CASE WHEN [is_on_time] = 0 THEN 1 ELSE 0 END) AS late_orders,
    CAST(
        100.0 * SUM(CASE WHEN [is_on_time] = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT_BIG(*), 0)
        AS decimal(6,2)
    ) AS on_time_percentage,
    AVG(CAST([actual_delivery_days] AS decimal(10,2)))
        AS avg_delivery_days
FROM delivery_payment
GROUP BY payment_method_group, installment_band
ORDER BY delivered_orders DESC;