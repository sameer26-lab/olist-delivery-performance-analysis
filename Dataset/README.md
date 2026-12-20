# Dataset Information

## 1. Dataset Name
Brazilian E-Commerce Public Dataset by Olist

## 2. Dataset Source
The dataset was obtained from Kaggle.

**Original Dataset Link:**  
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

**Dataset Provider:** Olist

## 3. Dataset Overview
The dataset contains anonymized historical e-commerce transaction records from the Brazilian marketplace. It covers approximately 100,000 orders placed between 2016 and 2018.

The dataset provides information about orders, customers, products, sellers, payments, reviews, and geographical locations.

## 4. Number of Files
The original dataset contains 9 CSV files.

| No. | CSV File Name | Description |
|---|---|---|
| 1 | olist_orders_dataset.csv | Order details and delivery timestamps |
| 2 | olist_customers_dataset.csv | Customer information and location |
| 3 | olist_order_items_dataset.csv | Products included in each order |
| 4 | olist_order_payments_dataset.csv | Payment information |
| 5 | olist_order_reviews_dataset.csv | Customer reviews and ratings |
| 6 | olist_products_dataset.csv | Product details and attributes |
| 7 | olist_sellers_dataset.csv | Seller information and location |
| 8 | olist_geolocation_dataset.csv | Brazilian ZIP-code geographical coordinates |
| 9 | product_category_name_translation.csv | Portuguese-to-English product category translation |

## 5. Dataset Usage in This Project
The dataset was used to analyze:
- Overall delivery performance.
- On-time and late delivery patterns.
- Delivery time and delay distribution.
- Seller-customer geographical distance.
- State-wise on-time delivery performance.

## 6. Data Processing
The original CSV files were imported into Microsoft SQL Server and processed through raw, staging, and analytics schemas. SQL was used for data validation, transformation, analytical modelling, and delivery performance analysis.

## 7. Important Note
The original dataset is not included in this repository. Users can download all nine CSV files directly from the original Kaggle source.

The dataset is provided under the Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International licence (CC BY-NC-SA 4.0). Please refer to the original Kaggle page for the complete licence terms.
