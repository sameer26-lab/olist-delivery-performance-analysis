USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [analytics].[dim_date] AS
WITH order_dates AS
(
    SELECT CAST([order_purchase_timestamp] AS date) AS calendar_date
    FROM [staging].[orders]

    UNION ALL
    SELECT CAST([order_approved_at] AS date)
    FROM [staging].[orders]

    UNION ALL
    SELECT CAST([order_delivered_carrier_date] AS date)
    FROM [staging].[orders]

    UNION ALL
    SELECT CAST([order_delivered_customer_date] AS date)
    FROM [staging].[orders]

    UNION ALL
    SELECT CAST([order_estimated_delivery_date] AS date)
    FROM [staging].[orders]
),
date_bounds AS
(
    SELECT
        MIN(calendar_date) AS min_date,
        MAX(calendar_date) AS max_date
    FROM order_dates
    WHERE calendar_date IS NOT NULL
),
numbers AS
(
    SELECT TOP (5000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) - 1 AS n
    FROM sys.all_objects AS a
    CROSS JOIN sys.all_objects AS b
    ORDER BY n
),
calendar AS
(
    SELECT DATEADD(day, n.n, d.min_date) AS calendar_date
    FROM date_bounds AS d
    CROSS JOIN numbers AS n
    WHERE n.n <= DATEDIFF(day, d.min_date, d.max_date)
)
SELECT
    CONVERT(int, CONVERT(char(8), calendar_date, 112)) AS date_key,
    calendar_date,
    YEAR(calendar_date) AS calendar_year,
    DATEPART(QUARTER, calendar_date) AS calendar_quarter,
    MONTH(calendar_date) AS month_number,
    DATENAME(MONTH, calendar_date) AS month_name,
    CONVERT(char(7), calendar_date, 120) AS year_month,
    DAY(calendar_date) AS day_of_month,
    ((DATEDIFF(day, CONVERT(date, '19000101', 112), calendar_date) % 7) + 1)
        AS weekday_number
FROM calendar;
GO

SELECT
    COUNT_BIG(*) AS dim_date_rows,
    COUNT_BIG(DISTINCT [date_key]) AS unique_date_keys,
    MIN([calendar_date]) AS first_date,
    MAX([calendar_date]) AS last_date
FROM [analytics].[dim_date];