# Customer Analysis Using SQL

## Project Overview

This project analyzes an online retail business's transactional data to understand customer purchasing behaviour, sales performance, product performance, and customer retention.

Using SQL and SQLite, I explored customer purchasing patterns, identified high-value customer segments through RFM analysis, and evaluated monthly customer retention using cohort analysis.

The objective was to transform raw transactional data into meaningful business insights and actionable recommendations.

## Business Objectives

- Analyze overall sales and revenue performance.
- Identify top-performing products and countries.
- Understand customer purchasing frequency and spending behaviour.
- Identify one-time and repeat customers.
- Segment customers using RFM analysis.
- Measure customer retention through cohort analysis.
- Provide data-driven business recommendations.

## Dataset

**Dataset:** Online Retail Dataset

**Source:** UCI Machine Learning Repository

**Original dataset size:** 541,909 records and 8 columns.

The dataset contains transactions from a UK-based online retail business between December 2010 and December 2011.

### Key Columns

| Column | Description |
|---|---|
| InvoiceNo | Transaction invoice number |
| StockCode | Product identifier |
| Description | Product description |
| Quantity | Quantity purchased |
| InvoiceDate | Transaction date and time |
| UnitPrice | Price per unit |
| CustomerID | Unique customer identifier |
| Country | Customer's country |

## Tools and Technologies

- **SQL:** Data cleaning, querying, aggregation, analysis, and customer segmentation.
- **SQLite:** Database management.
- **Python:** Dataset importing and database preparation.
- **Pandas:** Data handling.
- **OpenPyXL:** Excel file processing.
- **Visual Studio Code:** Development environment.
- **GitHub:** Project documentation and version control.

## Data Cleaning

The original dataset was imported into SQLite as `raw_online_retail`.

A cleaned table named `cleaned_online_retail` was created after applying the following operations:

- Removed records with missing CustomerID values.
- Removed cancelled transactions.
- Excluded transactions with zero or negative quantities.
- Excluded transactions with zero or negative unit prices.
- Removed exact duplicate rows.
- Converted CustomerID into an integer data type.
- Preserved the original raw table for reference.

### Data Cleaning Results

| Metric | Result |
|---|---:|
| Original records | 541,909 |
| Cleaned records | 392,692 |
| Unique customers | 4,338 |
| Unique invoices | 18,532 |

The cleaned dataset was used for all subsequent analyses.

## SQL Analysis Performed

### 1. Sales and Revenue Analysis

- Calculated total revenue, orders, units sold, and average order value.
- Analyzed monthly revenue trends.
- Evaluated country-wise sales performance.
- Identified top-performing products.
- Identified the highest-revenue customers.

### 2. Customer Purchasing Behaviour

- Analyzed customer order frequency.
- Identified one-time and repeat customers.
- Calculated customer-level purchasing metrics.
- Examined customer spending patterns.

### 3. RFM Analysis

Applied Recency, Frequency, and Monetary (RFM) analysis to evaluate customer value.

- **Recency:** Days since the customer's last purchase.
- **Frequency:** Number of distinct orders placed.
- **Monetary:** Total amount spent by the customer.

Customers were assigned scores from 1 to 5 using SQL window functions and grouped into eight segments:

- Champions
- Loyal Customers
- Potential Loyalists
- Recent Customers
- Big Spenders
- At Risk
- Lost Customers
- Others

### 4. Cohort Analysis

Performed monthly cohort analysis to understand customer retention.

- Identified each customer's first purchase month.
- Grouped customers into monthly cohorts.
- Calculated monthly purchase activity.
- Calculated cohort indexes.
- Measured monthly customer retention percentages.

## Key Findings

### Overall Business Performance

| KPI | Result |
|---|---:|
| Total Revenue | 8,887,208.89 |
| Total Orders | 18,532 |
| Unique Customers | 4,338 |
| Units Sold | 5,152,002 |
| Average Order Value | 479.56 |

### Sales Performance

- November 2011 recorded the highest monthly revenue of 1,156,205.61.
- The United Kingdom generated approximately 82% of total revenue.
- The Netherlands was the second-highest revenue-generating country.
- The product PAPER CRAFT, LITTLE BIRDIE recorded unusually high sales from a single invoice and was investigated separately.

### Customer Purchasing Behaviour

- 4,338 unique customers were analyzed.
- 2,845 customers made repeat purchases.
- 1,493 customers made only one purchase.
- The repeat customer percentage was **65.58%**.

### RFM Segmentation Findings

| Customer Segment | Customers | Customer % | Revenue % |
|---|---:|---:|---:|
| Champions | 1,004 | 23.14% | 65.79% |
| Loyal Customers | 442 | 10.19% | 10.49% |
| Big Spenders | 113 | 2.60% | 6.21% |
| At Risk | 557 | 12.84% | 5.37% |
| Potential Loyalists | 464 | 10.70% | 5.08% |
| Others | 1,036 | 23.88% | 4.71% |
| Lost Customers | 682 | 15.72% | 2.27% |
| Recent Customers | 40 | 0.92% | 0.08% |

**Key insight:** Champions represent only 23.14% of customers but generate 65.79% of total revenue, making them the most valuable customer segment.

### Cohort Analysis Findings

The December 2010 cohort contained 885 customers.

- Initial cohort size: 885 customers.
- January 2011 retention: 36.61%.
- February 2011 retention: 32.32%.
- March 2011 retention: 38.42%.

Customer activity fluctuated across subsequent months, indicating that some customers returned after skipping one or more months.

## Business Recommendations

1. **Retain Champions:** Introduce loyalty rewards, exclusive offers, and personalized promotions to maintain engagement with high-value customers.

2. **Develop Loyal Customers:** Encourage repeat purchases through targeted campaigns and loyalty incentives.

3. **Re-engage At Risk and Lost Customers:** Use personalized offers and win-back campaigns to encourage inactive customers to return.

4. **Convert Potential Loyalists:** Encourage second and third purchases through product recommendations and follow-up promotions.

5. **Improve Customer Onboarding:** Engage Recent Customers with introductory offers and personalized product recommendations.

6. **Diversify Geographic Revenue:** Explore opportunities to grow sales in countries outside the United Kingdom.

## Project Structure

```text
customer_analysis_sql/
│
├── data/
│   └── Online Retail.xlsx
│
├── sql/
│   ├── 01_data_exploration.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_sales_revenue_analysis.sql
│   └── 04_customer_cohort_analysis.sql
│
├── outputs/
│   └── analysis_results/
│       ├── cohort_retention.csv
│       ├── customer_rfm_segments.csv
│       ├── rfm_segment_summary.csv
│       ├── monthly_revenue.csv
│       ├── country_performance.csv
│       ├── top_products.csv
│       ├── top_customers.csv
│       ├── repeat_customer_analysis.csv
│       └── segment_behavior_profile.csv
│
├── import_data.py
├── requirements.txt
├── .gitignore
└── README.md
```

The SQLite database file is excluded from GitHub because of its size. It can be recreated locally using the original Excel dataset and the Python import script.

## How to Reproduce This Project

1. Clone or download this repository.
2. Install the required Python packages:

   ```bash
   pip install -r requirements.txt
   ```

3. Run the Python import script to create the SQLite database and import the dataset:

   ```bash
   python import_data.py
   ```

4. Open the generated database in SQLite using Visual Studio Code or another SQLite client.
5. Execute the SQL scripts in numerical order, starting with data exploration and cleaning.
6. Review the analysis outputs in the `outputs/analysis_results/` folder.

## Limitations

- The dataset covers a historical period from December 2010 to December 2011.
- December 2011 contains transactions only through December 9, so it is a partial month.
- Transactions without CustomerID were excluded from customer-level analysis.
- RFM scores use relative quintiles
