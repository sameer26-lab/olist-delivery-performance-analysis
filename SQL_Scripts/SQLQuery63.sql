/*
SQLQuery63
Purpose: Distance-wise Delivery Performance Analysis

Important:
- Analysis is at Order-Seller Pair level.
- Distance is estimated using ZIP-level average coordinates.
- Distance represents straight-line distance, not road distance.
- Multi-seller orders can appear more than once.
*/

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
        d.is_on_time,
        d.actual_delivery_days,

        cz.customer_latitude,
        cz.customer_longitude,

        s.seller_zip_latitude,
        s.seller_zip_longitude

    FROM analytics.fact_delivery AS d

    INNER JOIN analytics.fact_order_items AS oi
        ON d.order_id = oi.order_id

    INNER JOIN analytics.dim_customer AS c
        ON d.customer_id = c.customer_id

    LEFT JOIN Customer_ZIP_Coordinates AS cz
        ON c.customer_zip_code_prefix =
           cz.geolocation_zip_code_prefix

    INNER JOIN analytics.dim_seller AS s
        ON oi.seller_id = s.seller_id

    WHERE
        cz.customer_latitude IS NOT NULL
        AND cz.customer_longitude IS NOT NULL
        AND s.seller_zip_latitude IS NOT NULL
        AND s.seller_zip_longitude IS NOT NULL
),

Distance_Calculation AS
(
    SELECT
        order_id,
        seller_id,
        is_on_time,
        actual_delivery_days,

        6371.0 * 2 * ASIN
        (
            SQRT
            (
                POWER
                (
                    SIN
                    (
                        RADIANS(
                            customer_latitude -
                            seller_zip_latitude
                        ) / 2
                    ),
                    2
                )
                +
                COS(RADIANS(customer_latitude))
                *
                COS(RADIANS(seller_zip_latitude))
                *
                POWER
                (
                    SIN
                    (
                        RADIANS(
                            customer_longitude -
                            seller_zip_longitude
                        ) / 2
                    ),
                    2
                )
            )
        ) AS Estimated_Distance_KM

    FROM Order_Seller_Coordinates
),

Distance_Bands AS
(
    SELECT
        order_id,
        seller_id,
        is_on_time,
        actual_delivery_days,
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

    FROM Distance_Calculation
)

SELECT
    Distance_Band,

    COUNT(*) AS Order_Seller_Pair_Count,

    SUM(CAST(is_on_time AS INT)) AS On_Time_Pairs,

    COUNT(*) - SUM(CAST(is_on_time AS INT))
        AS Late_Pairs,

    CAST
    (
        100.0 * SUM(CAST(is_on_time AS INT))
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS On_Time_Delivery_Rate_Percent,

    CAST
    (
        AVG(CAST(actual_delivery_days AS FLOAT))
        AS DECIMAL(10,2)
    ) AS Average_Actual_Delivery_Days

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