# Business Sales Analysis Dashboard – Power BI

## Project Overview
This project analyzes business sales performance using Microsoft Power BI. The dashboard provides an interactive view of sales, profitability, product performance, business segments, and monthly sales trends.

## Project Objectives
- Analyze overall sales and profit performance.
- Compare sales across countries and products.
- Understand sales distribution across business segments.
- Evaluate profitability across discount bands.
- Track monthly sales trends.
- Enable interactive analysis using slicers.

## Tools & Technologies
- Microsoft Power BI Desktop
- Power Query
- DAX
- Microsoft Excel

## Dataset
The project uses Microsoft's Financial Sample dataset.

- Total records: 700
- Data format: Excel
- Key fields: Segment, Country, Product, Units Sold, Sales, Profit, Discounts, Date, and Year.

## Dashboard KPIs
- Total Sales
- Total Profit
- Overall Profit Margin
- Total Units Sold

## Dashboard Visualizations
1. Sales by Country
2. Sales by Product (Top 5)
3. Sales by Segment
4. Profit by Discount Band
5. Monthly Sales Trend

## Interactive Features
- Year slicer
- Product slicer
- Combined filtering across dashboard visuals

## Dashboard Preview

![Business Sales Dashboard](outputs/Business_Sales_Dashboard.png)

## Project Structure

```text
power_bi_sales_analysis/
│
├── data/
│   └── Financial_Sample.xlsx
│
├── outputs/
│   └── Business_Sales_Dashboard.png
│
├── Business_Sales_Analysis.pbix
└── README.md
```

## Key Learnings
- Importing and transforming data using Power Query.
- Creating calculated columns and DAX measures.
- Designing interactive Power BI dashboards.
- Using slicers and visual-level filters.
- Presenting business performance through data visualization.

## Conclusion
This project demonstrates the use of Power BI to transform raw business data into an interactive dashboard that supports sales and profitability analysis.
