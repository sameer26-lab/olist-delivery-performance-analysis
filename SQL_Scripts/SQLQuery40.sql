USE [Olist_Ecommerce_Analysis];
GO

SELECT 'dim_customer' AS model_object,
       COUNT_BIG(*) AS row_count,
       COUNT_BIG(DISTINCT [customer_id]) AS unique_key_count
FROM [analytics].[dim_customer]

UNION ALL

SELECT 'dim_product',
       COUNT_BIG(*),
       COUNT_BIG(DISTINCT [product_id])
FROM [analytics].[dim_product]

UNION ALL

SELECT 'dim_seller',
       COUNT_BIG(*),
       COUNT_BIG(DISTINCT [seller_id])
FROM [analytics].[dim_seller]

UNION ALL

SELECT 'dim_order',
       COUNT_BIG(*),
       COUNT_BIG(DISTINCT [order_id])
FROM [analytics].[dim_order]

UNION ALL

SELECT 'dim_date',
       COUNT_BIG(*),
       COUNT_BIG(DISTINCT [date_key])
FROM [analytics].[dim_date]

UNION ALL

SELECT 'fact_order_items',
       (SELECT COUNT_BIG(*) FROM [analytics].[fact_order_items]),
       (
           SELECT COUNT_BIG(*)
           FROM
           (
               SELECT [order_id], [order_item_id]
               FROM [analytics].[fact_order_items]
               GROUP BY [order_id], [order_item_id]
           ) AS item_keys
       )

UNION ALL

SELECT 'fact_delivery',
       COUNT_BIG(*),
       COUNT_BIG(DISTINCT [order_id])
FROM [analytics].[fact_delivery];
GO

SELECT
    'dim_order -> dim_customer' AS relationship_name,
    COUNT_BIG(*) AS orphan_rows
FROM [analytics].[dim_order] AS o
LEFT JOIN [analytics].[dim_customer] AS c
    ON o.[customer_id] = c.[customer_id]
WHERE c.[customer_id] IS NULL

UNION ALL

SELECT 'fact_order_items -> dim_order',
       COUNT_BIG(*)
FROM [analytics].[fact_order_items] AS f
LEFT JOIN [analytics].[dim_order] AS o
    ON f.[order_id] = o.[order_id]
WHERE o.[order_id] IS NULL

UNION ALL

SELECT 'fact_order_items -> dim_product',
       COUNT_BIG(*)
FROM [analytics].[fact_order_items] AS f
LEFT JOIN [analytics].[dim_product] AS p
    ON f.[product_id] = p.[product_id]
WHERE p.[product_id] IS NULL

UNION ALL

SELECT 'fact_order_items -> dim_seller',
       COUNT_BIG(*)
FROM [analytics].[fact_order_items] AS f
LEFT JOIN [analytics].[dim_seller] AS s
    ON f.[seller_id] = s.[seller_id]
WHERE s.[seller_id] IS NULL

UNION ALL

SELECT 'fact_delivery -> dim_order',
       COUNT_BIG(*)
FROM [analytics].[fact_delivery] AS f
LEFT JOIN [analytics].[dim_order] AS o
    ON f.[order_id] = o.[order_id]
WHERE o.[order_id] IS NULL

UNION ALL

SELECT 'fact_delivery -> dim_customer',
       COUNT_BIG(*)
FROM [analytics].[fact_delivery] AS f
LEFT JOIN [analytics].[dim_customer] AS c
    ON f.[customer_id] = c.[customer_id]
WHERE c.[customer_id] IS NULL;