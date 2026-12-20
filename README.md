# E-Commerce Delivery Performance and Last-Mile Efficiency Analysis

## Project Overview

This project focuses on analysing delivery performance and last-mile efficiency in the Brazilian e-commerce marketplace using the Olist E-Commerce Public Dataset.

The study examines delivery timelines, on-time delivery performance, geographical distance between sellers and customers, and state-wise delivery variations.

The main purpose is to identify delivery patterns and understand how geographical distance is associated with delivery efficiency.

## Dataset Source and Description

This project uses the **Brazilian E-Commerce Public Dataset by Olist**, obtained from Kaggle.

The dataset contains anonymized historical e-commerce records covering approximately 100,000 orders placed between 2016 and 2018.

It consists of nine CSV files covering orders, customers, order items, payments, reviews, products, sellers, geographical locations, and product category translations.

**Original Dataset Source:** [Download the Olist Brazilian E-Commerce Dataset from Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

For a detailed description of all nine CSV files and their use in this project, refer to the [Dataset Documentation](Dataset/README.md).

## Project Objectives

- Analyse overall e-commerce delivery performance.
- Calculate on-time and late delivery rates.
- Examine the distribution of delivery delays.
- Analyse delivery performance based on seller-customer geographical distance.
- Compare on-time delivery performance across Brazilian states.
- Develop an interactive Power BI dashboard to communicate business insights.

## Dataset Description

The project uses the Olist Brazilian E-Commerce Public Dataset, which contains anonymised historical marketplace data.

The dataset includes information about orders, customers, sellers, products, order items, payments, reviews and geographical locations.

**Dataset Period:** September 2016 – November 2018

## Tools and Technologies

- Microsoft SQL Server – Data storage, preparation, modelling and analysis.
- Microsoft Power BI – Interactive dashboard development and visualisation.
- SQL – Data transformation, validation and analytical queries.

## Project Workflow

1. Dataset collection and auditing.
2. Raw data import into SQL Server.
3. Data cleaning and preparation.
4. Development of analytical data models.
5. SQL-based delivery performance analysis.
6. Power BI dashboard development.
7. Interpretation of results and business recommendations.

## Key Findings

- Total delivered orders analysed: 96,470.
- On-time deliveries: 88,644.
- Late deliveries: 7,826.
- Overall on-time delivery rate: 91.89%.
- Overall late delivery rate: 8.11%.
- Average delivery time: 12.50 days.
- Average delay among late deliveries: 10.62 days.

The geographical analysis also indicates that delivery performance varies across seller-customer distance groups and Brazilian states.

## Power BI Dashboard

The project includes two interactive dashboard pages:

1. Delivery Performance Overview
2. Distance & Last-Mile Analysis

The Power BI dashboard file and screenshots will be added to this repository.

## Repository Contents

The repository will contain:

- Power BI dashboard file (`.pbix`)
- SQL scripts
- Dashboard screenshots
- Project documentation
- Business insights and recommendations

## Project Scope and Limitations

This study uses historical secondary data from the Olist marketplace. Geographical distance is calculated as straight-line distance between seller and customer locations. It does not represent actual road distance or delivery routes.

The analysis identifies patterns and associations in delivery performance and does not establish causal relationships.

## Author

**Sameer**

BCA – Data Analytics

## Academic Project

This project has been developed as part of the Bachelor of Computer Applications (BCA) major project.

## Power BI Dashboard

The interactive Power BI dashboard developed for this project is available below.

**Dashboard File:** Olist_Delivery_Performance.pbix

**Version:** 1.0

**Download Dashboard:** [Download Olist Delivery Performance Dashboard](https://github.com/sameer26-lab/olist-delivery-performance-analysis/releases/tag/v1.0)

The dashboard contains two analytical pages:

1. Delivery Performance Overview
2. Distance & Last-Mile Analysis

The downloaded `.pbix` file can be opened using Microsoft Power BI Desktop.
