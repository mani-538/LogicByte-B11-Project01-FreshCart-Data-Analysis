# FreshCart — Grocery Order Data Cleaning & Business Analysis

**LogicByte Data Analytics Internship | Batch 011 | Project 1**  
**Author:** Manikandan M

---

## Project Overview

FreshCart is a grocery business data analytics project focused on cleaning, validating, and analyzing 2025 order-level data to uncover meaningful business insights.

The project addresses real-world data quality issues and evaluates business performance across revenue, profitability, product categories, payment methods, and city-level order cancellations.

The complete workflow uses **Python, Excel, and SQL**, with key metrics cross-verified across all three tools to ensure consistency and reliability.

---

## Project Objectives

- Identify and resolve data quality issues in the raw grocery order dataset.
- Standardize dates, city names, product categories, and payment methods.
- Handle duplicate records and invalid or incomplete entries.
- Calculate revenue, cost, profit, and profit margins.
- Analyze monthly trends, category performance, and city-level cancellations.
- Build business-focused visualizations and actionable recommendations.
- Validate analytical results across Python, Excel, and SQL.

---

## Repository Structure

```text
FreshCart/
│
├── p1_freshcart_orders_raw.csv
├── p1_products.csv
├── p1_schema.sql
├── p1_starter.ipynb
│
├── FreshCart_Cleaned_Orders_Manikandan_M.csv
├── FreshCart_Analysis_Ready_Manikandan_M.csv
├── FreshCart_Analysis_Manikandan_M.xlsx
├── FreshCart_SQL_Manikandan_M.sql
│
├── chart1_monthly_revenue_profit.png
├── chart2_category_margin.png
├── chart3_city_cancellation.png
│
├── FreshCart_Process_Report_Manikandan_M.pdf
└── FreshCart_Walkthrough_Manikandan_M_Compressed.mp4
```

### File Descriptions

| File                                        | Description                                                                |
| ------------------------------------------- | -------------------------------------------------------------------------- |
| `p1_freshcart_orders_raw.csv`               | Original raw order dataset (2,657 rows × 12 columns), preserved unchanged  |
| `p1_products.csv`                           | Product master catalog containing 36 products, categories, and cost prices |
| `p1_schema.sql`                             | Starter SQL schema for products and orders                                 |
| `p1_starter.ipynb`                          | Completed Python notebook with analysis, outputs, and charts               |
| `FreshCart_Cleaned_Orders_Manikandan_M.csv` | Cleaned dataset containing 2,577 records and 12 columns                    |
| `FreshCart_Analysis_Ready_Manikandan_M.csv` | Extended dataset with calculated analytical metrics                        |
| `FreshCart_Analysis_Manikandan_M.xlsx`      | Excel workbook containing KPI summaries, formulas, and analysis sheets     |
| `FreshCart_SQL_Manikandan_M.sql`            | SQL table creation statements and six business analysis queries            |
| `chart1_monthly_revenue_profit.png`         | Monthly delivered revenue and profit trend                                 |
| `chart2_category_margin.png`                | Profit margin comparison across product categories                         |
| `chart3_city_cancellation.png`              | Order cancellation rate comparison across cities                           |
| `FreshCart_Process_Report_Manikandan_M.pdf` | Detailed project documentation, findings, and recommendations              |
| `FreshCart_Walkthrough_Manikandan_M.mp4`    | Recorded project walkthrough                                               |

---

## Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib
- **Jupyter Notebook / Google Colab:** Data cleaning and analysis
- **Microsoft Excel:** KPI calculations, formulas, and business analysis
- **SQL:** Data querying and business performance analysis
- **Git & GitHub:** Version control and project documentation

---

## Key Project Results

| Metric                |       Result |
| --------------------- | -----------: |
| Original records      |        2,657 |
| Final cleaned records |        2,577 |
| Delivered revenue     | ₹8,09,220.15 |
| Delivered profit      | ₹1,03,087.15 |
| Overall profit margin |       12.74% |

---

## Key Business Insights

- **Category performance:** Staples generated the highest revenue, while Bakery, Fruits & Vegetables, and Personal Care achieved stronger profit margins.
- **Monthly performance:** November recorded the highest revenue, while August recorded the highest profit.
- **City performance:** Kolkata had the highest cancellation rate at 21.05%, highlighting a potential fulfillment issue.
- **Business opportunity:** Reviewing discounts on low-margin products and investigating city-level cancellations could improve profitability.

---

## Project Outcome

The project demonstrates an end-to-end data analytics workflow, from raw data auditing and cleaning to business analysis, visualization, and recommendations.

By reconciling results across Python, Excel, and SQL, the project establishes a consistent analytical foundation for data-driven grocery business decisions.
