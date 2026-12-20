# Business Insights – E-Commerce Delivery Performance and Last-Mile Efficiency Analysis

## 1. Introduction

This document presents the key business insights obtained from the analysis of the Olist Brazilian E-Commerce Public Dataset. The analysis focuses on delivery performance, delivery delays, geographical distance, and state-wise variations.

Microsoft SQL Server was used for data preparation, modelling, validation, and analytical queries. Microsoft Power BI was used to create interactive dashboards for presenting the findings.

The purpose of this analysis is to identify delivery performance patterns and highlight areas that may require further operational attention.

## 2. Overall Delivery Performance

The analysis covered 96,470 successfully delivered orders.

Key findings:

- Total delivered orders: 96,470
- Orders delivered on time: 88,644
- Orders delivered late: 7,826
- On-time delivery rate: 91.89%
- Late delivery rate: 8.11%
- Average delivery time: 12.50 days
- Average delay among late orders: 10.62 days
- Maximum recorded positive delivery delay: 188 days

### Business Interpretation

The overall on-time delivery rate of 91.89% indicates that most delivered orders reached customers on or before their estimated delivery dates. However, the 8.11% late delivery rate shows that a portion of customers experienced delivery delays.

The average delay of 10.62 days among late orders suggests that some delayed deliveries experienced substantial delays. These cases may require further investigation to understand the underlying operational circumstances.

## 3. Delivery Delay Distribution

The delivery analysis classified orders into different delivery outcome groups:

- On-time or early deliveries: 88,644 orders (91.89%).
- Late on the same calendar day: 1,292 orders (1.34%).
- 1–7 days late: 3,672 orders (3.81%).
- 8–14 days late: 1,478 orders (1.53%).
- 15–30 days late: 1,039 orders (1.08%).

### Business Interpretation

Most delivered orders were completed on time or earlier than the estimated delivery date. However, the delay distribution shows that late deliveries occurred across different delay ranges.

The different delay categories can help distinguish relatively short delays from more substantial delays and support further investigation of delivery performance.

## 4. Geographical Distance and Delivery Performance

The geographical analysis examined 109,653 order-seller pairs using calculated straight-line geographical distances between seller and customer locations.

Key findings:

| Geographical Distance | On-Time Delivery Rate | Average Delivery Time |
|---|---:|---:|
| Less than 100 km | 93.61% | 6.47 days |
| 2,000 km or more | 86.48% | 21.04 days |

### Business Interpretation

The results indicate a difference in delivery performance across geographical distance groups.

Order-seller pairs with distances below 100 km recorded a higher on-time delivery rate and shorter average delivery time than pairs with distances of 2,000 km or more.

This suggests that geographical distance is associated with delivery performance in the analysed dataset. Longer-distance deliveries may require additional attention when evaluating delivery timelines and service expectations.

**Note:** The distance represents straight-line geographical distance calculated from available coordinates. It does not represent actual road distance, delivery routes, or transportation time.

## 5. State-Wise Delivery Performance

The state-wise analysis identified differences in on-time delivery performance across Brazilian states.

Key findings:

- Highest on-time delivery rate: Rondônia (RO) – 97.12%.
- Lowest on-time delivery rate: Alagoas (AL) – 76.07%.

### Business Interpretation

The difference between the highest and lowest performing states indicates geographical variation in delivery outcomes.

States with comparatively lower on-time delivery rates may be considered for further investigation. However, the observed differences alone do not establish the reasons for delivery delays.

Additional operational information would be required to identify the factors responsible for these variations.

## 6. Key Business Implications

Based on the findings, the following business implications can be identified:

1. **Monitor late deliveries:** The 8.11% late delivery rate indicates an opportunity to monitor delayed orders and investigate recurring patterns.

2. **Pay attention to long-distance deliveries:** The lower on-time delivery rate and longer average delivery time in the 2,000 km or more distance group highlight the importance of monitoring geographically distant deliveries.

3. **Investigate state-wise variations:** Differences in state-level delivery performance can help identify locations requiring additional analysis.

4. **Review substantial delays:** Orders with considerably long delays may require individual investigation to understand the circumstances associated with their delivery outcomes.

5. **Use dashboard-based monitoring:** Interactive Power BI dashboards can help users explore delivery performance across geographical and operational dimensions available in the dataset.

## 7. Recommendations

The following recommendations are based on the observed analytical patterns:

1. Regularly monitor on-time and late delivery rates.
2. Investigate recurring delays in geographical areas with comparatively lower delivery performance.
3. Review delivery estimates for long-distance customer-seller pairs.
4. Examine orders with unusually long delivery delays.
5. Compare delivery performance across Brazilian states.
6. Use geographical distance as one of the factors when evaluating delivery performance.
7. Maintain consistent data-quality checks for delivery dates and geographical coordinates.
8. Use dashboard reports to support periodic delivery performance reviews.

These recommendations are analytical suggestions. Their effectiveness would need to be evaluated using additional operational data and real-world implementation.

## 8. Limitations of the Analysis

The analysis has the following limitations:

1. The dataset contains historical records from approximately 2016 to 2018 and may not represent current delivery conditions.
2. Carrier-specific information is not available for evaluating individual carrier performance.
3. Warehouse locations and warehouse-level operational information are not available.
4. Actual transportation routes and road distances are not available.
5. Straight-line geographical distance is used as an approximation of geographical separation.
6. The dataset does not provide a reliable classification of Tier 2 cities.
7. The analysis is descriptive and observational; it does not establish causal relationships.
8. The findings depend on the completeness and accuracy of the available dataset.

## 9. Conclusion

The analysis provides an overview of e-commerce delivery performance using historical Olist marketplace data. Although the overall on-time delivery rate was 91.89%, geographical distance and state-wise variations revealed differences in delivery outcomes.

The findings highlight the importance of monitoring delayed deliveries, examining long-distance deliveries, and investigating geographical variations.

The SQL Server analysis and Power BI dashboards provide a structured approach to understanding these patterns and presenting business-relevant information. Further operational data would be necessary to identify the precise causes of delays and evaluate specific last-mile improvement strategies.
