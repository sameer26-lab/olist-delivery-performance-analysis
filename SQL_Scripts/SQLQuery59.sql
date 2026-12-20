SELECT
    COUNT(*) AS Total_Delivered_Order_Seller_Pairs,

    SUM(
        CASE
            WHEN c.customer_zip_code_prefix IS NOT NULL
             AND s.seller_zip_latitude IS NOT NULL
             AND s.seller_zip_longitude IS NOT NULL
            THEN 1 ELSE 0
        END
    ) AS Pairs_With_Seller_Coordinates,

    SUM(
        CASE
            WHEN c.customer_zip_code_prefix IS NOT NULL
             AND s.seller_zip_latitude IS NOT NULL
             AND s.seller_zip_longitude IS NOT NULL
            THEN 0 ELSE 1
        END
    ) AS Pairs_Missing_Seller_Coordinates

FROM analytics.fact_delivery AS d

INNER JOIN analytics.fact_order_items AS oi
    ON d.order_id = oi.order_id

INNER JOIN analytics.dim_customer AS c
    ON d.customer_id = c.customer_id

INNER JOIN analytics.dim_seller AS s
    ON oi.seller_id = s.seller_id;