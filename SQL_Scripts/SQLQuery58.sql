SELECT
    COUNT(*) AS Total_Sellers,
    COUNT(seller_zip_latitude) AS Sellers_With_Latitude,
    COUNT(seller_zip_longitude) AS Sellers_With_Longitude,
    COUNT(*) - COUNT(seller_zip_latitude) AS Sellers_Without_Coordinates
FROM analytics.dim_seller;