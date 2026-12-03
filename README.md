# E-Commerce Sales Analysis

## Project overview
An end-to-end beginner-friendly Data Analyst portfolio project using a **synthetic practice dataset** of 1,200 e-commerce order-line records covering 2024–2025. It explores revenue, profit, order trends, products, categories, customers, cities, payment methods and order statuses.

> Dataset note: This is generated sample data for learning and portfolio practice. It is not real company/customer data and must not be presented as business-verified results.

## Tools
- Excel: data review, PivotTables, PivotCharts and KPI summaries
- MySQL 8.0: schema, aggregation, joins/window-function practice (queries included)
- Python: Pandas cleaning and grouped analysis
- Power BI: interactive dashboard using supplied DAX measures

## Folder structure
- `data/ecommerce_sales.csv` — source dataset
- `excel/ECommerce_Sales_Analysis.xlsx` — workbook with raw data and summary sheets
- `sql/schema.sql` — database/table creation
- `sql/analysis_queries.sql` — 20 analysis queries
- `python/analyze_sales.py` — reproducible Pandas analysis
- `powerbi/DAX_Measures_and_Dashboard_Guide.md` — DAX and report design
- `outputs/` — generated CSV summaries after running Python

## Setup

### 1. Excel
Open `excel/ECommerce_Sales_Analysis.xlsx`. Review `Raw_Data`, `KPI_Summary`, `Category_Summary`, `Monthly_Summary`, `Top_Products` and `City_Summary`.
Practice filtering, sorting, PivotTables and charts. Refresh pivots if you modify the source data.

### 2. MySQL Workbench
1. Install MySQL Server 8.0+ and MySQL Workbench.
2. Open `sql/schema.sql` and execute it.
3. In the `ecommerce_analysis` schema, right-click `sales` → Table Data Import Wizard.
4. Import `data/ecommerce_sales.csv`; map columns by name and confirm `Order_Date` is DATE.
5. Open and run `sql/analysis_queries.sql` one query at a time.

### 3. Python
From the project root:
```bash
python -m venv .venv
# Windows:
.venv\Scripts\activate
# macOS/Linux:
source .venv/bin/activate
pip install -r requirements.txt
python python/analyze_sales.py
```
The script creates CSV summaries in `outputs/`.

### 4. Power BI Desktop
1. Get Data → Text/CSV → select `data/ecommerce_sales.csv`.
2. Check `Order_Date` data type is Date and numeric columns are numeric.
3. Create the measures from `powerbi/DAX_Measures_and_Dashboard_Guide.md`.
4. Build visuals using the recommended report layout in that guide.
5. Save as `ECommerce_Sales_Dashboard.pbix`.

## Suggested analysis questions
1. Which category contributes the most revenue and profit?
2. How does revenue change month by month?
3. Which products are the top 10 by revenue?
4. Which cities contribute the most sales?
5. Which payment method is most frequently used?
6. What percentage of orders are cancelled or returned?
7. Which customers place repeat completed orders?

## Important KPI definitions
- Revenue: sum of `Sales`; cancelled and returned rows have zero sales in this practice dataset.
- Profit: `Sales - Cost`.
- AOV: revenue divided by distinct orders with positive sales.
- Cancellation/return rate: respective order count divided by all order records.

## Portfolio / interview explanation
"I analyzed a sample e-commerce sales dataset using Excel, SQL, Python and Power BI. I checked data quality, analyzed revenue and profit by month, category, product and city, and prepared KPI measures for an interactive dashboard. The goal was to identify sales trends and the strongest-performing product categories."

Be transparent that this is a self-practice project with synthetic data. Do not claim it was built for a real client or company.
