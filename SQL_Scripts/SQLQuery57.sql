SELECT
    COUNT(*) AS Total_Sellers,

    COUNT(g.geolocation_zip_code_prefix) AS Sellers_With_Geolocation_Match,

    COUNT(*) - COUNT(g.geolocation_zip_code_prefix) AS Sellers_Without_Geolocation_Match

FROM analytics.dim_seller AS s

LEFT JOIN
(
    SELECT DISTINCT
        geolocation_zip_code_prefix
    FROM staging.geolocation
) AS g
    ON s.seller_zip_code_prefix = g.geolocation_zip_code_prefix;