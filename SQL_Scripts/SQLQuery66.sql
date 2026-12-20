SELECT
    Distance_Band,
    Order_Seller_Pair_Count,
    On_Time_Pairs,
    Late_Pairs,
    On_Time_Delivery_Rate_Percent,
    Average_Actual_Delivery_Days
FROM analytics.vw_distance_delivery_performance
ORDER BY
    CASE Distance_Band
        WHEN 'Below 100 km' THEN 1
        WHEN '100–499 km' THEN 2
        WHEN '500–999 km' THEN 3
        WHEN '1,000–1,999 km' THEN 4
        WHEN '2,000 km and Above' THEN 5
    END;