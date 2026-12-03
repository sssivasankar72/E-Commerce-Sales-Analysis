USE ecommerce_analysis;

-- 1. Total revenue, orders, units and profit
SELECT ROUND(SUM(Sales),2) AS total_revenue,
       COUNT(DISTINCT Order_ID) AS total_orders,
       SUM(Quantity) AS units_sold,
       ROUND(SUM(Profit),2) AS total_profit
FROM sales;

-- 2. Monthly revenue trend
SELECT DATE_FORMAT(Order_Date,'%Y-%m') AS month,
       ROUND(SUM(Sales),2) AS revenue
FROM sales GROUP BY month ORDER BY month;

-- 3. Revenue by product category
SELECT Category, ROUND(SUM(Sales),2) AS revenue
FROM sales GROUP BY Category ORDER BY revenue DESC;

-- 4. Profit by category
SELECT Category, ROUND(SUM(Profit),2) AS profit
FROM sales GROUP BY Category ORDER BY profit DESC;

-- 5. Top 10 products by revenue
SELECT Product_Name, SUM(Quantity) AS units,
       ROUND(SUM(Sales),2) AS revenue
FROM sales GROUP BY Product_ID, Product_Name
ORDER BY revenue DESC LIMIT 10;

-- 6. Top 10 customers by spending
SELECT Customer_ID, ROUND(SUM(Sales),2) AS customer_spend
FROM sales GROUP BY Customer_ID ORDER BY customer_spend DESC LIMIT 10;

-- 7. City-wise revenue
SELECT City, ROUND(SUM(Sales),2) AS revenue
FROM sales GROUP BY City ORDER BY revenue DESC;

-- 8. State-wise revenue
SELECT State, ROUND(SUM(Sales),2) AS revenue
FROM sales GROUP BY State ORDER BY revenue DESC;

-- 9. Payment method distribution
SELECT Payment_Method, COUNT(*) AS order_count,
       ROUND(SUM(Sales),2) AS revenue
FROM sales GROUP BY Payment_Method ORDER BY order_count DESC;

-- 10. Order status counts
SELECT Order_Status, COUNT(*) AS orders
FROM sales GROUP BY Order_Status ORDER BY orders DESC;

-- 11. Average order value (AOV), excluding cancelled/returned zero-sales orders
SELECT ROUND(SUM(Sales)/NULLIF(COUNT(DISTINCT CASE WHEN Sales>0 THEN Order_ID END),0),2) AS AOV
FROM sales;

-- 12. Monthly profit trend
SELECT DATE_FORMAT(Order_Date,'%Y-%m') AS month,
       ROUND(SUM(Profit),2) AS profit
FROM sales GROUP BY month ORDER BY month;

-- 13. Discount impact by category
SELECT Category, ROUND(AVG(Discount),2) AS avg_discount,
       ROUND(SUM(Sales),2) AS revenue
FROM sales GROUP BY Category ORDER BY revenue DESC;

-- 14. Return and cancellation rate
SELECT Order_Status, COUNT(*) AS order_count,
       ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM sales),2) AS pct_of_orders
FROM sales GROUP BY Order_Status;

-- 15. Product-level profit margin
SELECT Product_Name, ROUND(SUM(Profit),2) AS profit,
       ROUND(100*SUM(Profit)/NULLIF(SUM(Sales),0),2) AS profit_margin_pct
FROM sales GROUP BY Product_ID, Product_Name
ORDER BY profit DESC;

-- 16. Weekday revenue
SELECT DAYNAME(Order_Date) AS weekday,
       ROUND(SUM(Sales),2) AS revenue
FROM sales GROUP BY weekday ORDER BY revenue DESC;

-- 17. Repeat customers (more than one non-zero-sales order)
SELECT Customer_ID, COUNT(DISTINCT Order_ID) AS completed_orders,
       ROUND(SUM(Sales),2) AS revenue
FROM sales WHERE Sales>0
GROUP BY Customer_ID HAVING COUNT(DISTINCT Order_ID)>1
ORDER BY completed_orders DESC;

-- 18. High-value orders (sales greater than 5,000)
SELECT Order_ID, Order_Date, Customer_ID, Sales
FROM sales WHERE Sales>5000 ORDER BY Sales DESC;

-- 19. Running monthly revenue total (MySQL 8 window function)
SELECT month, revenue,
       SUM(revenue) OVER (ORDER BY month) AS running_revenue
FROM (
  SELECT DATE_FORMAT(Order_Date,'%Y-%m') AS month, SUM(Sales) AS revenue
  FROM sales GROUP BY month
) monthly;

-- 20. Rank products within each category by revenue
SELECT Category, Product_Name, revenue,
       DENSE_RANK() OVER (PARTITION BY Category ORDER BY revenue DESC) AS category_rank
FROM (
  SELECT Category, Product_Name, SUM(Sales) AS revenue
  FROM sales GROUP BY Category, Product_ID, Product_Name
) p;
