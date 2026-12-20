USE [Olist_Ecommerce_Analysis];
GO

SELECT 'orders.order_id' AS key_name,
       COUNT_BIG(*) AS row_count,
       COUNT_BIG(DISTINCT [order_id]) AS unique_key_count
FROM [staging].[orders]

UNION ALL

SELECT 'customers.customer_id',
       COUNT_BIG(*),
       COUNT_BIG(DISTINCT [customer_id])
FROM [staging].[customers]

UNION ALL

SELECT 'products.product_id',
       COUNT_BIG(*),
       COUNT_BIG(DISTINCT [product_id])
FROM [staging].[products]

UNION ALL

SELECT 'sellers.seller_id',
       COUNT_BIG(*),
       COUNT_BIG(DISTINCT [seller_id])
FROM [staging].[sellers]

UNION ALL

SELECT 'order_items: order_id + order_item_id',
       (SELECT COUNT_BIG(*) FROM [staging].[order_items]),
       COUNT_BIG(*)
FROM (
    SELECT [order_id], [order_item_id]
    FROM [staging].[order_items]
    GROUP BY [order_id], [order_item_id]
) AS item_keys;