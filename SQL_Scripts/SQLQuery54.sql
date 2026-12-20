SELECT
    COUNT(*) AS Total_Customers,

    COUNT(g.geolocation_zip_code_prefix) AS Customers_With_Geolocation_Match,

    COUNT(*) - COUNT(g.geolocation_zip_code_prefix) AS Customers_Without_Geolocation_Match

FROM analytics.dim_customer AS c

LEFT JOIN
(
    SELECT DISTINCT
        geolocation_zip_code_prefix
    FROM staging.geolocation
) AS g
    ON c.customer_zip_code_prefix = g.geolocation_zip_code_prefix;