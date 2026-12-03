"""E-Commerce Sales Analysis - run from project root: python python/analyze_sales.py"""
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
df = pd.read_csv(ROOT / "data" / "ecommerce_sales.csv", parse_dates=["Order_Date"])

# Basic validation
print("Rows:", len(df))
print("Missing values by column:\n", df.isna().sum())
print("Duplicate Order_IDs:", df["Order_ID"].duplicated().sum())

# Clean text fields and ensure numeric types
for col in ["Product_Name", "Category", "City", "State", "Payment_Method", "Order_Status"]:
    df[col] = df[col].astype("string").str.strip()
for col in ["Quantity", "Unit_Price", "Discount", "Sales", "Cost", "Profit"]:
    df[col] = pd.to_numeric(df[col], errors="coerce").fillna(0)

# Exclude cancelled/returned orders from sales KPIs (their Sales is already zero in this dataset)
completed = df[df["Sales"] > 0].copy()
completed["Month"] = completed["Order_Date"].dt.to_period("M").astype(str)

kpis = pd.DataFrame({
    "Metric": ["Revenue", "Profit", "Orders", "Units Sold", "Average Order Value"],
    "Value": [
        completed["Sales"].sum(),
        completed["Profit"].sum(),
        completed["Order_ID"].nunique(),
        completed["Quantity"].sum(),
        completed["Sales"].sum() / completed["Order_ID"].nunique()
    ]
})
category = completed.groupby("Category", as_index=False).agg(
    Revenue=("Sales", "sum"), Profit=("Profit", "sum"), Units=("Quantity", "sum")
).sort_values("Revenue", ascending=False)
monthly = completed.groupby("Month", as_index=False).agg(
    Revenue=("Sales", "sum"), Profit=("Profit", "sum")
)
top_products = completed.groupby("Product_Name", as_index=False).agg(
    Revenue=("Sales", "sum"), Units=("Quantity", "sum")
).sort_values("Revenue", ascending=False).head(10)
city = completed.groupby("City", as_index=False)["Sales"].sum().sort_values("Sales", ascending=False)

out = ROOT / "outputs"
out.mkdir(exist_ok=True)
kpis.to_csv(out / "kpi_summary.csv", index=False)
category.to_csv(out / "category_summary.csv", index=False)
monthly.to_csv(out / "monthly_summary.csv", index=False)
top_products.to_csv(out / "top_products.csv", index=False)
city.to_csv(out / "city_summary.csv", index=False)

print("\nKPI SUMMARY\n", kpis.to_string(index=False))
print("\nCATEGORY SUMMARY\n", category.to_string(index=False))
print("\nSaved analysis files to:", out)
