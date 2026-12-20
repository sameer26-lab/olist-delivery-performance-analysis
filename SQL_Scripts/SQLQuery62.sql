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

Calculated_Distances AS
(
    SELECT
        order_id,
        seller_id,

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

    FROM Order_Seller_Coordinates

    WHERE customer_latitude IS NOT NULL
      AND customer_longitude IS NOT NULL
      AND seller_latitude IS NOT NULL
      AND seller_longitude IS NOT NULL
),

Distance_Bands AS
(
    SELECT
        order_id,
        seller_id,
        Estimated_Distance_KM,

        CASE
            WHEN Estimated_Distance_KM < 100
                THEN 'Below 100 km'

            WHEN Estimated_Distance_KM < 500
                THEN '100–499 km'

            WHEN Estimated_Distance_KM < 1000
                THEN '500–999 km'

            WHEN Estimated_Distance_KM < 2000
                THEN '1,000–1,999 km'

            ELSE '2,000 km and Above'
        END AS Distance_Band

    FROM Calculated_Distances
)

SELECT
    Distance_Band,
    COUNT(*) AS Order_Seller_Pair_Count,
    CAST(
        AVG(Estimated_Distance_KM) AS DECIMAL(12,2)
    ) AS Average_Estimated_Distance_KM

FROM Distance_Bands

GROUP BY Distance_Band

ORDER BY
    CASE Distance_Band
        WHEN 'Below 100 km' THEN 1
        WHEN '100–499 km' THEN 2
        WHEN '500–999 km' THEN 3
        WHEN '1,000–1,999 km' THEN 4
        WHEN '2,000 km and Above' THEN 5
    END;