# E-commerce sales and customer analytics

How much did customers spend, which products generated the most revenue, and how often did buyers return? This project uses Python and pandas for data preparation, MySQL for business queries, and Power BI for reporting.

[Power BI report](dashboard/Ecommerce_Sales_Customer_Analytic.pbix) · [Analysis notebook](notebooks/01_data_loading_and_inspection.ipynb) · [SQL queries](sql/business_analysis.sql) · [Summary CSV](data/cleaned/business_summary.csv)

## Results

| Measure | Value |
| --- | ---: |
| Revenue | £10,642,110.80 |
| Orders | 19,960 |
| Average order value | £533.17 |
| Unique customers | 4,338 |
| Unique products | 3,922 |
| Countries | 38 |
| Transaction rows | 524,878 |

An order can contain several products. Counting distinct invoice numbers gives 19,960 orders, while counting rows gives 524,878 line items. Average order value divides revenue by the order count.

![Monthly revenue across the reporting period](images/monthly_revenue.png)

## How the analysis works

1. **Clean the transactions.** Check for duplicates, cancellations, missing descriptions and invalid prices or quantities. Calculate line revenue as quantity multiplied by unit price.
2. **Compare markets and products.** Group revenue by month and country. Compare the products with the highest sales value against those with the most units sold. Revenue rankings alone cannot establish profitability.
3. **Group customers by purchasing behaviour.** Recency measures how recently a customer bought something, frequency counts orders and monetary value measures total spend. The [RFM data](data/cleaned/rfm_customer_data.csv) and [elbow plot](images/elbow_method.png) support the K-means segmentation analysis.

| Where did sales come from? | Which products led by revenue? |
| --- | --- |
| ![Top countries by revenue](images/top_10_countries_revenue.png) | ![Top products by revenue](images/top_10_products_revenue.png) |

## Explore the project

- **Power BI** — Download the report and open it in Power BI Desktop. To refresh the data, point the queries to your local copies of the [cleaned files](data/cleaned).
- **Python** — Install the [dependencies](requirements.txt) in a virtual environment and open the notebook in Jupyter. Check its input paths before running it. The repository includes cleaned data.
- **MySQL** — Review the [loader](src/load_to_mysql.py) and set up a local database named `ecommerce_analytics` with a `sales` table. Run the SQL queries against that table and compare the totals with the summary CSV.

## Example query

```sql
SELECT COUNT(DISTINCT InvoiceNo) AS orders,
       ROUND(SUM(Revenue), 2) AS revenue,
       ROUND(SUM(Revenue) / NULLIF(COUNT(DISTINCT InvoiceNo), 0), 2) AS average_order_value
FROM sales;
```

**Author** · Rahul Boppena
