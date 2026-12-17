E-Commerce Pricing Strategy Analysis

Project Overview

An end-to-end data analytics project designed to analyze e-commerce product pricing, discount strategies, category performance, and customer engagement using an Amazon product dataset.

The project aims to identify discount patterns, understand product and category performance, and generate data-driven insights to support better pricing decisions.

Business Objectives

- Analyze the relationship between discount levels and customer engagement.
- Compare product pricing across different categories.
- Identify categories with higher product counts and customer engagement.
- Evaluate product ratings and discount patterns.
- Support more informed pricing and discount strategy decisions.

Tools & Technologies

Tool| Purpose
Python| Data cleaning and analysis
Pandas| Data manipulation
MySQL| Data storage and SQL analysis
Power BI| Interactive dashboard development
Power BI Desktop| Data visualization and reporting

Dataset Information

- Source: Kaggle – Amazon Sales Dataset
- Dataset: Amazon Sales Dataset by karkavelrajaj
- Original Records: Approximately 1,465
- Final Cleaned Records: 1,348
- Columns: 21 after data preparation and feature engineering

Key Dataset Fields

- Product ID
- Product Name
- Category
- Actual Price
- Discounted Price
- Discount Percentage
- Rating
- Rating Count

Data Cleaning & Preparation

Data preparation was performed using Python and Pandas.

- Handled missing values.
- Removed duplicate records.
- Cleaned price and discount columns.
- Converted columns into appropriate data types.
- Split product categories into main and subcategories.
- Created additional features:
  - Discount Amount
  - Discount Band
  - Price Band

The cleaned dataset was stored as a CSV file and loaded into MySQL for SQL analysis.

SQL Analysis

Used MySQL to perform business-focused analysis through 10 SQL queries, covering:

- Overall product pricing metrics.
- Category-wise product performance.
- Discount band analysis.
- Average product ratings.
- Customer engagement analysis.
- Price band analysis.
- Top products based on rating count.
- High-discount products with lower ratings.

Power BI Dashboard

Developed an interactive dashboard with four analytical pages.

1. Executive Overview

- Overall product performance KPIs.
- Product distribution by category.
- Product distribution by discount band.
- Price band analysis.
- Customer engagement overview.

2. Category Analysis

- Category performance KPIs.
- Category rating versus customer engagement.
- Average discount by category.
- Product distribution by category.
- Category rating breakdown.

3. Discount Analysis

- Average discount metrics.
- Average discount amount.
- Average discounted price.
- Customer engagement by discount band.
- Average rating by discount band.
- Discount band performance matrix.

4. Product Analysis

- Highest product rating.
- Average customer engagement.
- Average discounted price.
- Top products by customer engagement.
- Product performance details table.
- Product share by category.

Key Project Metrics

Metric| Value
Total Products| 1,348
Average Actual Price| ₹5,700.51
Average Discounted Price| ₹3,310.27
Average Discount| 46.66%
Average Product Rating| 4.09
Average Rating Count| 17,656.85

Key Insights

- Electronics and Home & Kitchen have the highest product counts, with 490 and 447 products respectively.
- The 40–60% discount band contains the largest number of products, with 449 products.
- The 60–80% discount band has the highest average rating count among the discount bands, at approximately 22,256.61.
- Products with discounts above 80% show lower average customer engagement compared with the 60–80% discount band.
- Product ratings and customer engagement vary across categories and discount levels.

Important Dataset Limitation

The dataset does not contain actual units sold, order-level transactions, or verified revenue information.

Therefore, "rating_count" is used as a customer engagement proxy for analysis. It should not be interpreted as actual sales volume.

Project Structure

Ecommerce_Pricing_Strategy/
│
├── data/
├── charts/
├── reports/
├── outputs/
│   └── amazon_cleaned.csv
│
├── main.py
└── README.md

Project Outcome

This project demonstrates an end-to-end data analytics workflow, including data cleaning with Python, SQL-based business analysis, and interactive Power BI dashboard development.

It provides insights into product pricing, discount patterns, category performance, and customer engagement to support data-driven pricing decisions.