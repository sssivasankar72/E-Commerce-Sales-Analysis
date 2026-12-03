-- MySQL 8.0+
CREATE DATABASE IF NOT EXISTS ecommerce_analysis;
USE ecommerce_analysis;

DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
    Order_ID VARCHAR(20) PRIMARY KEY,
    Order_Date DATE NOT NULL,
    Customer_ID VARCHAR(20) NOT NULL,
    Product_ID VARCHAR(10) NOT NULL,
    Product_Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Quantity INT NOT NULL,
    Unit_Price DECIMAL(10,2) NOT NULL,
    Discount DECIMAL(10,2) NOT NULL DEFAULT 0,
    Sales DECIMAL(12,2) NOT NULL,
    Cost DECIMAL(12,2) NOT NULL,
    Profit DECIMAL(12,2) NOT NULL,
    City VARCHAR(60),
    State VARCHAR(60),
    Payment_Method VARCHAR(40),
    Order_Status VARCHAR(30)
);

-- Import data/ecommerce_sales.csv using MySQL Workbench Table Data Import Wizard.
-- Ensure Order_Date is imported as DATE and numeric columns as DECIMAL/INT.
CREATE INDEX idx_sales_date ON sales(Order_Date);
CREATE INDEX idx_sales_category ON sales(Category);
CREATE INDEX idx_sales_customer ON sales(Customer_ID);
