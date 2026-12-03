# Power BI DAX Measures
Create these measures after loading `data/ecommerce_sales.csv` into a table named `Sales`.

Total Revenue = SUM(Sales[Sales])

Total Profit = SUM(Sales[Profit])

Total Orders = DISTINCTCOUNT(Sales[Order_ID])

Units Sold = SUM(Sales[Quantity])

Average Order Value =
DIVIDE([Total Revenue], CALCULATE(DISTINCTCOUNT(Sales[Order_ID]), Sales[Sales] > 0))

Profit Margin % =
DIVIDE([Total Profit], [Total Revenue], 0)

Completed Orders =
CALCULATE(DISTINCTCOUNT(Sales[Order_ID]), Sales[Sales] > 0)

Cancelled Orders =
CALCULATE(DISTINCTCOUNT(Sales[Order_ID]), Sales[Order_Status] = "Cancelled")

Returned Orders =
CALCULATE(DISTINCTCOUNT(Sales[Order_ID]), Sales[Order_Status] = "Returned")

Cancellation Rate % =
DIVIDE([Cancelled Orders], [Total Orders], 0)

Return Rate % =
DIVIDE([Returned Orders], [Total Orders], 0)

# Recommended report layout
- KPI cards: Total Revenue, Total Profit, Total Orders, Units Sold, Average Order Value
- Line chart: Order_Date (Month hierarchy) vs Total Revenue
- Clustered bar chart: Category vs Total Revenue and Total Profit
- Bar chart: Product_Name vs Total Revenue (Top N = 10)
- Map or bar chart: City vs Total Revenue
- Donut chart: Payment_Method vs Total Orders
- Slicers: Order_Date, Category, State, Order_Status
- Format revenue/profit as INR currency; rates as percentage.
