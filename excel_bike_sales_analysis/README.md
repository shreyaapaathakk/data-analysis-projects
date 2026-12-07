# Bike Sales Analysis Dashboard – Excel

## Project Overview
This project analyzes customer demographics and bike purchasing behavior using Microsoft Excel. The goal is to identify customer groups and characteristics associated with higher bike purchase rates and present the findings through an interactive dashboard.

## Dataset
- **Dataset:** Bike Sales Dataset
- **Records:** 1,026
- **Columns:** 13 original columns, plus one calculated column (Age Brackets)
- **Source:** [Alex The Analyst – Excel Tutorial Dataset](https://github.com/AlexTheAnalyst/Excel-Tutorial/blob/main/Excel%20Project%20Dataset.xlsx)

## Tools Used
- Microsoft Excel 2010
- Excel Tables
- PivotTables and PivotCharts
- Excel formulas
- Slicers
- Data visualization

## Project Workflow

### 1. Data Preparation
- Converted the dataset into an Excel Table.
- Checked for duplicate customer IDs.
- Checked all columns for missing values.
- Reviewed categorical values and numerical ranges.
- Created an Age Brackets calculated column.

### 2. Exploratory Data Analysis
Analyzed bike purchasing behavior across:
- Age groups
- Gender
- Income
- Regions
- Commute distances

### 3. Dashboard Development
Created an interactive dashboard featuring:
- Total Customers
- Bikes Purchased
- Purchase Rate
- Average Income
- Four PivotCharts
- Region slicer
- Age Brackets slicer
- Key business insights

The slicers are connected to the PivotTables, allowing users to explore customer purchasing behavior across different regions and age groups.

## Dashboard Preview

![Bike Sales Dashboard](outputs/Bike_Sales_Dashboard.png)

## Key Findings

- Overall bike purchase rate: **48.25%**
- Middle-aged customers had the highest purchase rate at **54.66%**.
- Pacific had the highest regional purchase rate at **58.91%**.
- Customers commuting 2–5 miles had a purchase rate of **58.64%**.
- Customers commuting 10+ miles had the lowest purchase rate at **29.20%**.
- Average income among bike purchasers was **$57,474.75**, compared with **$55,028.25** among non-purchasers.

## Business Recommendations

- Prioritize middle-aged customer segments in targeted marketing campaigns.
- Explore opportunities to improve bike purchase engagement in North America.
- Investigate customer preferences among long-distance commuters.
- Use regional and demographic insights to develop more targeted marketing strategies.

These findings describe associations in the dataset and do not establish causation.

## Repository Structure

```text
excel_bike_sales_analysis/
│
├── data/
│   └── Bike_Sales_Dataset.xlsx
│
├── outputs/
│   ├── Bike_Sales_Analysis.xlsx
│   └── Bike_Sales_Dashboard.png
│
└── README.md
```

## Conclusion
This project demonstrates the use of Microsoft Excel for data preparation, exploratory analysis, PivotTable reporting, interactive dashboard development, and business insight generation.
