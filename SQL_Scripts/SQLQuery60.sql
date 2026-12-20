WITH Customer_ZIP_Coordinates AS
(
    SELECT
        geolocation_zip_code_prefix,
        AVG(geolocation_lat) AS customer_zip_latitude,
        AVG(geolocation_lng) AS customer_zip_longitude
    FROM staging.geolocation
    GROUP BY geolocation_zip_code_prefix
)
SELECT
    COUNT(*) AS Total_Delivered_Order_Seller_Pairs,

    SUM(
        CASE
            WHEN czc.customer_zip_latitude IS NOT NULL
             AND czc.customer_zip_longitude IS NOT NULL
            THEN 1 ELSE 0
        END
    ) AS Pairs_With_Customer_Coordinates,

    SUM(
        CASE
            WHEN s.seller_zip_latitude IS NOT NULL
             AND s.seller_zip_longitude IS NOT NULL
            THEN 1 ELSE 0
        END
    ) AS Pairs_With_Seller_Coordinates,

    SUM(
        CASE
            WHEN czc.customer_zip_latitude IS NOT NULL
             AND czc.customer_zip_longitude IS NOT NULL
             AND s.seller_zip_latitude IS NOT NULL
             AND s.seller_zip_longitude IS NOT NULL
            THEN 1 ELSE 0
        END
    ) AS Pairs_With_Both_Coordinates,

    SUM(
        CASE
            WHEN czc.customer_zip_latitude IS NULL
              OR czc.customer_zip_longitude IS NULL
              OR s.seller_zip_latitude IS NULL
              OR s.seller_zip_longitude IS NULL
            THEN 1 ELSE 0
        END
    ) AS Pairs_Missing_Any_Coordinate

FROM analytics.fact_delivery AS d

INNER JOIN analytics.fact_order_items AS oi
    ON d.order_id = oi.order_id

INNER JOIN analytics.dim_customer AS c
    ON d.customer_id = c.customer_id

LEFT JOIN Customer_ZIP_Coordinates AS czc
    ON c.customer_zip_code_prefix = czc.geolocation_zip_code_prefix

INNER JOIN analytics.dim_seller AS s
    ON oi.seller_id = s.seller_id;