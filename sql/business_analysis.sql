USE ecommerce_analytics;

SHOW TABLES;
SELECT COUNT(*) AS total_rows
FROM sales;
DESCRIBE sales;
USE ecommerce_analytics;
SELECT 
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM sales;
SELECT 
    COUNT(DISTINCT InvoiceNo) AS total_orders
FROM sales;
SELECT 
    COUNT(DISTINCT CustomerID) AS unique_customers
FROM sales;
SELECT COUNT(*) AS total_rows
FROM sales;
SELECT 
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM sales;
SELECT 
    COUNT(DISTINCT InvoiceNo) AS total_orders
FROM sales;
SELECT 
    COUNT(DISTINCT CustomerID) AS unique_customers
FROM sales;
SELECT
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS month,
    ROUND(SUM(Revenue), 2) AS revenue
FROM sales
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY month;
SELECT
    Description,
    ROUND(SUM(Revenue), 2) AS revenue
FROM sales
WHERE Description IS NOT NULL
  AND UPPER(Description) NOT IN (
      'POSTAGE',
      'DOTCOM POSTAGE',
      'MANUAL'
  )
GROUP BY Description
ORDER BY revenue DESC
LIMIT 10;
SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS revenue
FROM sales
GROUP BY Country
ORDER BY revenue DESC
LIMIT 10;
SELECT
    CustomerID,
    ROUND(SUM(Revenue), 2) AS total_spent
FROM sales
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 10;
SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    ROUND(SUM(Revenue), 2) AS total_spent
FROM sales
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY total_orders DESC
LIMIT 10;
SELECT
    Description,
    SUM(Quantity) AS units_sold
FROM sales
WHERE Description IS NOT NULL
  AND UPPER(Description) NOT IN (
      'POSTAGE',
      'DOTCOM POSTAGE',
      'MANUAL'
  )
GROUP BY Description
ORDER BY units_sold DESC
LIMIT 10;