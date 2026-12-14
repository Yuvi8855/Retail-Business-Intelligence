# Retail Business Intelligence Project

## Project Overview

This project focuses on analyzing retail transaction data to identify sales trends, product performance, customer purchasing patterns, and geographic revenue distribution.

The project uses Python for data cleaning and exploratory data analysis, MySQL for querying and analyzing transactional data, and Power BI for creating interactive business dashboards.

## Project Objectives

- Analyze overall retail sales and revenue performance.
- Identify top-performing products.
- Understand customer purchasing behavior.
- Analyze country-wise sales performance.
- Explore monthly revenue trends.
- Identify cancellations and unusual transactions.
- Present business insights through interactive dashboards.

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data analysis |
| Pandas & NumPy | Data cleaning and manipulation |
| Matplotlib & Seaborn | Data visualization |
| MySQL | SQL-based data analysis |
| Power BI | Interactive dashboards |
| Google Colab | Python development |

## Dataset Information

**Dataset:** Online Retail II

**Original Dataset Size:** 1,067,371 rows and 8 columns.

**Date Range:** December 2009 – December 2011.

The dataset contains retail transaction information, including:
- Invoice
- StockCode
- Description
- Quantity
- InvoiceDate
- Price
- Customer ID
- Country

## Project Workflow

### 1. Data Cleaning and Exploratory Data Analysis

Performed using Python in Google Colab.

- Removed duplicate records.
- Examined missing values.
- Identified negative quantities and invalid prices.
- Analyzed transaction patterns.
- Created revenue and date-related features.
- Performed exploratory data analysis.

**Cleaning Result:** Reduced the dataset from 1,067,371 to 1,033,036 rows after duplicate removal.

### 2. SQL Analysis

Performed using MySQL Workbench.

Analysis includes:
- Overall sales performance.
- Monthly revenue analysis.
- Top 10 products by revenue.
- Country-wise sales analysis.
- Customer analysis.
- Average order value.
- Transaction and cancellation analysis.
- Unusual invoice analysis.

### 3. Power BI Dashboard

Created interactive dashboards to understand business performance.

**Dashboard Page 1 – Executive Overview**
- Total Revenue
- Total Orders
- Total Customers
- Total Units Sold
- Monthly Revenue Trend

**Dashboard Page 2 – Product & Geographic Analysis**
- Top 10 Products by Revenue and Quantity
- Product Category Contribution
- Revenue by Country
- Top 10 Countries by Revenue and Quantity

## Repository Structure

```text
Retail-Business-Intelligence/
│
├── Retail_Business_Intelligence.ipynb
├── Retail_Analysis_main.sql
├── retail_bi.pbix
└── README.md
```

## Key Findings

- Analyzed over one million retail transaction records.
- Identified product and geographic sales performance.
- Examined monthly revenue patterns.
- Investigated cancellations and negative transactions.
- Evaluated the impact of unusually large invoices on revenue.

## Tools & Skills Demonstrated

Python | Pandas | NumPy | Data Cleaning | EDA | SQL | MySQL | Power BI | Data Visualization | Business Intelligence

## Author

**Yuvraj Rajput**

GitHub: [Yuvi8855](https://github.com/Yuvi8855)

---

*This project was developed as a practical demonstration of data analytics and business intelligence skills.*
