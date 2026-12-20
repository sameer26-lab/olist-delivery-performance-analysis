SELECT TOP 10
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng
FROM staging.geolocation
ORDER BY geolocation_zip_code_prefix;