USE [Olist_Ecommerce_Analysis];
GO

WITH customer_zip_geo AS
(
    SELECT
        [geolocation_zip_code_prefix],
        AVG([geolocation_lat]) AS customer_latitude,
        AVG([geolocation_lng]) AS customer_longitude
    FROM [staging].[geolocation]
    WHERE [geolocation_lat] IS NOT NULL
      AND [geolocation_lng] IS NOT NULL
    GROUP BY [geolocation_zip_code_prefix]
),
order_seller_pairs AS
(
    SELECT DISTINCT
        oi.[order_id],
        oi.[seller_id],
        o.[customer_id]
    FROM [analytics].[fact_order_items] AS oi
    JOIN [analytics].[dim_order] AS o
        ON oi.[order_id] = o.[order_id]
),
pair_locations AS
(
    SELECT
        p.[order_id],
        p.[seller_id],
        s.[seller_zip_latitude],
        s.[seller_zip_longitude],
        cg.[customer_latitude],
        cg.[customer_longitude]
    FROM order_seller_pairs AS p
    LEFT JOIN [analytics].[dim_seller] AS s
        ON p.[seller_id] = s.[seller_id]
    LEFT JOIN [analytics].[dim_customer] AS c
        ON p.[customer_id] = c.[customer_id]
    LEFT JOIN customer_zip_geo AS cg
        ON c.[customer_zip_code_prefix] =
           cg.[geolocation_zip_code_prefix]
),
haversine_values AS
(
    SELECT
        *,
        CASE
            WHEN [seller_zip_latitude] IS NULL
              OR [seller_zip_longitude] IS NULL
              OR [customer_latitude] IS NULL
              OR [customer_longitude] IS NULL
            THEN CAST(NULL AS float)
            ELSE
                POWER(
                    SIN(RADIANS([customer_latitude] - [seller_zip_latitude]) / 2.0),
                    2
                )
                + COS(RADIANS([seller_zip_latitude]))
                * COS(RADIANS([customer_latitude]))
                * POWER(
                    SIN(RADIANS([customer_longitude] - [seller_zip_longitude]) / 2.0),
                    2
                )
        END AS haversine_a
    FROM pair_locations
),
distances AS
(
    SELECT
        *,
        CASE
            WHEN haversine_a IS NULL THEN CAST(NULL AS float)
            ELSE 6371.0 * 2.0 * ASIN(
                SQRT(
                    CASE
                        WHEN haversine_a > 1 THEN 1
                        WHEN haversine_a < 0 THEN 0
                        ELSE haversine_a
                    END
                )
            )
        END AS estimated_distance_km
    FROM haversine_values
),
bucketed AS
(
    SELECT
        CASE
            WHEN estimated_distance_km IS NULL THEN 1
            WHEN estimated_distance_km < 100 THEN 2
            WHEN estimated_distance_km < 500 THEN 3
            WHEN estimated_distance_km < 1000 THEN 4
            WHEN estimated_distance_km < 2000 THEN 5
            ELSE 6
        END AS bucket_order,
        CASE
            WHEN estimated_distance_km IS NULL THEN 'Missing ZIP coordinates'
            WHEN estimated_distance_km < 100 THEN 'Under 100 km'
            WHEN estimated_distance_km < 500 THEN '100-499 km'
            WHEN estimated_distance_km < 1000 THEN '500-999 km'
            WHEN estimated_distance_km < 2000 THEN '1000-1999 km'
            ELSE '2000 km or more'
        END AS distance_band,
        estimated_distance_km
    FROM distances
)
SELECT
    distance_band,
    COUNT_BIG(*) AS order_seller_pairs,
    CAST(AVG(CAST(estimated_distance_km AS decimal(10,2)))
         AS decimal(10,2)) AS avg_estimated_distance_km
FROM bucketed
GROUP BY bucket_order, distance_band
ORDER BY bucket_order;