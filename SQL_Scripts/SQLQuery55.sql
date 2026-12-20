SELECT
    geolocation_zip_code_prefix,
    AVG(geolocation_lat) AS customer_zip_latitude,
    AVG(geolocation_lng) AS customer_zip_longitude
FROM staging.geolocation
GROUP BY
    geolocation_zip_code_prefix
ORDER BY
    geolocation_zip_code_prefix;