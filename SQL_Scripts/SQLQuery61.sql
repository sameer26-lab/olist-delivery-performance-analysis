WITH Customer_ZIP_Coordinates AS
(
    SELECT
        geolocation_zip_code_prefix,
        AVG(geolocation_lat) AS customer_latitude,
        AVG(geolocation_lng) AS customer_longitude
    FROM staging.geolocation
    GROUP BY geolocation_zip_code_prefix
),

Order_Seller_Coordinates AS
(
    SELECT
        d.order_id,
        oi.seller_id,
        c.customer_zip_code_prefix,
        czc.customer_latitude,
        czc.customer_longitude,
        s.seller_zip_latitude AS seller_latitude,
        s.seller_zip_longitude AS seller_longitude
    FROM analytics.fact_delivery AS d

    INNER JOIN analytics.fact_order_items AS oi
        ON d.order_id = oi.order_id

    INNER JOIN analytics.dim_customer AS c
        ON d.customer_id = c.customer_id

    LEFT JOIN Customer_ZIP_Coordinates AS czc
        ON c.customer_zip_code_prefix =
           czc.geolocation_zip_code_prefix

    INNER JOIN analytics.dim_seller AS s
        ON oi.seller_id = s.seller_id
),

Valid_Coordinates AS
(
    SELECT *
    FROM Order_Seller_Coordinates
    WHERE customer_latitude IS NOT NULL
      AND customer_longitude IS NOT NULL
      AND seller_latitude IS NOT NULL
      AND seller_longitude IS NOT NULL
)

SELECT
    order_id,
    seller_id,
    customer_zip_code_prefix,
    customer_latitude,
    customer_longitude,
    seller_latitude,
    seller_longitude,

    CAST(
        6371.0 * 2 * ASIN(
            SQRT(
                POWER(
                    SIN(
                        RADIANS(
                            seller_latitude - customer_latitude
                        ) / 2
                    ), 2
                )
                +
                COS(RADIANS(customer_latitude))
                *
                COS(RADIANS(seller_latitude))
                *
                POWER(
                    SIN(
                        RADIANS(
                            seller_longitude - customer_longitude
                        ) / 2
                    ), 2
                )
            )
        )
        AS DECIMAL(12,2)
    ) AS Estimated_Distance_KM

FROM Valid_Coordinates
ORDER BY order_id, seller_id;