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
    COUNT(*) AS Total_Customers,

    COUNT(czc.customer_zip_latitude) AS Customers_With_Latitude,

    COUNT(czc.customer_zip_longitude) AS Customers_With_Longitude,

    COUNT(*) - COUNT(czc.customer_zip_latitude) AS Customers_Without_Coordinates

FROM analytics.dim_customer AS c

LEFT JOIN Customer_ZIP_Coordinates AS czc
    ON c.customer_zip_code_prefix = czc.geolocation_zip_code_prefix;