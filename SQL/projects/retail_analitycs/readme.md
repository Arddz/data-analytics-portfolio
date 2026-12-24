# Retail Sales Analysis Using SQL

## Project Overview

This project analyzes retail transaction data using MySQL to identify sales performance, product performance, and customer purchasing behavior.

The analysis focuses on transforming transactional data into meaningful business insights that can support data-driven decision-making.

## Business Questions

This project aims to answer the following business questions:

1. How much revenue does the business generate each month?
2. What are the top 3 products by revenue?
3. What are the top 3 best-selling products by quantity?
4. Who are the top 5 customers based on total spending?
5. What is the Average Order Value (AOV)?
6. Which product categories contribute the most to total revenue?
7. How does the number of orders change over time?
8. How frequently do customers make purchases?

## Dataset Information

The dataset is synthetically generated for educational and portfolio purposes.

| Dataset | Records |
|---|---:|
| Customers | 5 |
| Products | 10 |
| Calendar Dates | 365 |
| Orders | 10 |
| Sales Order Lines | 20 |

**Transaction Period:** January – March 2026

## Database Schema

This project uses a Star Schema consisting of one fact table and three dimension tables.

- `fact_sales`: Stores transaction-level product sales.
- `dim_customers`: Stores customer information.
- `dim_product`: Stores product information.
- `dim_date`: Stores calendar and date attributes.

**Fact Table Grain:** One row represents one product line within an order.

## Tools & Technologies

- MySQL 8.4.3
- DBeaver Community
- SQL
- Git & GitHub

## SQL Analysis

The analysis includes:

- Monthly Revenue Analysis
- Top Products by Revenue
- Top Products by Quantity Sold
- Customer Spending Analysis
- Average Order Value (AOV)
- Revenue Contribution by Category
- Monthly Order Trends
- Customer Purchase Frequency

## Key Findings

- Total revenue reached **Rp8,100,000** across 10 orders.
- Average Order Value (AOV) was **Rp810,000**.
- Running Shoes generated the highest revenue among individual products.
- Electronics contributed the largest share of revenue at approximately **34.88%**.
- Monthly order volume decreased from 5 orders in January to 2 orders in March.
- Each of the five customers made 2 purchases during the observed period.

## Project Structure

```text
retail-analytics/
├── 01_create_tables.sql
├── 02_insert_data.sql
├── 03_data_analysis.sql
└── README.md
```

## How to Run

1. Clone this repository.
2. Open the SQL scripts using DBeaver or another MySQL client.
3. Execute `01_create_tables.sql` to create the database and tables.
4. Execute `02_insert_data.sql` to populate the tables.
5. Execute `03_data_analysis.sql` to perform the analysis.

---

**Note:** This project uses synthetic data and is intended for learning and portfolio demonstration, not as a representation of actual business performance.