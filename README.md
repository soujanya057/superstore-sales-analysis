# Superstore Sales Analysis

An end-to-end analysis of the Superstore sample dataset (10,194 order lines, 5,111 orders, 2023 to 2026) using Python, Excel, SQL and Power BI, to find out what drives sales and profit.

> The data is a public sample dataset, not a real company, so the findings demonstrate the analysis and are not real market facts.

## Tools
Python (pandas), Excel (PivotTables), SQL (MySQL), Power BI, DAX

## Project Structure
- `data/` – raw Superstore workbook (`raw/`) and the cleaned file (`superstore_clean.csv`)
- `scripts/` – Python script that checks and prepares the data
- `sql/` – 17 analysis queries (`analysis.sql`)
- `excel/` – Excel summary and PivotTables
- `powerbi/` – Power BI dashboard file (.pbix)
- `images/` – dashboard screenshots

## What I Did
1. Checked the Orders sheet for missing values and duplicates, then added a Returned flag from the Returns sheet and the regional manager from the People sheet with Python
2. Built an Excel summary and PivotTables for sales, profit, region, sub-category, monthly trend and discount level
3. Wrote 17 SQL queries using aggregation, CASE, subqueries, CTEs and window functions to answer business questions
4. Built a Calendar table, a discount band column and DAX measures (Total Sales, Total Profit, Profit Margin %, Avg Order Value, Heavy Discount Lines %, YoY Growth %)
5. Built a 2-page Power BI dashboard: Sales Overview, and Profitability and Discount Impact

## Dashboard Preview

### Sales Overview
![Sales Overview](Screenshots/Sales.png)
### Profitability and Discount Impact
![Profitability and Discount Impact](Screenshots/profitability_discounts.png)

## Key Insights
- **Sales are growing:** Sales were about 494K in 2023, 473K in 2024, 614K in 2025 and 746K in 2026, and September to December bring about 51.5% of annual sales.
- **Furniture sells but barely earns:** Furniture brings about 32% of sales but only a 2.6% margin, against about 17% for Technology and Office Supplies. Tables (-17.8K) and Bookcases (-3.6K) lose money.
- **Heavy discounts lose money:** Lines discounted by 30% or more lose about 136K in total, and about 97% of them make a loss. Lines with no discount earn about 327K.
- **Central has the weakest margin:** Its margin is 7.9%, with the highest average discount (24.1%). Its heavy-discount lines lose about 52K, more than its total profit of about 40K.
- **Discounts don't explain every loss:** Binders have the highest average discount (36.9%) and still earn about 31K, while Supplies lose money with only a 7.6% average discount.

The full write-up is in [dashboard_insights.md](dashboard_insights.md).

## How to Reproduce
1. Run `pip install pandas xlrd`
2. Run `python scripts/prepare_superstore.py` to create `data/superstore_clean.csv`
3. Import `data/superstore_clean.csv` into a MySQL table named `sales`, then run the queries in `sql/analysis.sql`
4. Open `powerbi/superstore_dashboard.pbix` in Power BI Desktop
