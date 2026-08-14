# E-Commerce Sales & Customer Analytics

## 📊 Project Overview

This project analyzes e-commerce sales and customer transaction data to understand sales performance, customer behavior, product performance, and geographical sales.

The project uses Python for data cleaning and analysis, MySQL for SQL business analysis, and Power BI for interactive dashboard visualization.

---

## 🎯 Objectives

- Analyze overall sales performance
- Identify monthly revenue trends
- Find top-performing products
- Analyze revenue by country
- Identify high-value customers
- Perform customer analysis using RFM
- Segment customers using K-Means clustering
- Perform business analysis using SQL
- Build an interactive Power BI dashboard

---

## 🛠️ Tech Stack

- Python 3.12
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Scikit-learn
- Jupyter Notebook
- MySQL
- MySQL Workbench
- SQLAlchemy
- Power BI
- VS Code
- Git & GitHub

---

## 📂 Project Structure

```text
Ecommerce-Sales-Customer-Analytics/
│
├── data/
│   ├── raw/
│   └── cleaned/
│       ├── clean_ecommerce_data.csv
│       ├── customer_analysis_data.csv
│       ├── rfm_customer_data.csv
│       └── business_summary.csv
│
├── notebooks/
│   └── 01_data_loading_and_inspection.ipynb
│
├── sql/
│   └── business_analysis.sql
│
├── src/
│   └── load_to_mysql.py
│
├── dashboard/
├── images/
├── README.md
├── .gitignore
└── requirements.txt
```

---

## 📋 Dataset

The dataset contains e-commerce transaction information including:

- Invoice Number
- Stock Code
- Product Description
- Quantity
- Invoice Date
- Unit Price
- Customer ID
- Country
- Revenue

The cleaned dataset contains approximately 525K transaction rows.

---

## 🧹 Data Cleaning

The dataset was cleaned using Python and Pandas.

Main cleaning steps included:

- Handling missing product descriptions
- Removing duplicate records
- Removing cancelled transactions
- Removing invalid quantities
- Removing invalid prices
- Creating a Revenue column
- Creating monthly date information

### Revenue Calculation

```text
Revenue = Quantity × UnitPrice
```

---

## 📈 Exploratory Data Analysis

The analysis includes:

- Monthly revenue analysis
- Product revenue analysis
- Product quantity analysis
- Country revenue analysis
- Customer spending analysis
- Order analysis

### Key Results

**Total Revenue:**

£10,642,110.80

**Best Month:**

November 2011 — £1,503,866.78

**Lowest Month:**

February 2011 — £522,545.56

**Unique Customers:**

19,960

**Unique Products:**

4,338

---

## 🏆 Top Product Analysis

Products were analyzed based on revenue and quantity sold.

High-performing products included:

- REGENCY CAKESTAND 3 TIER
- PAPER CRAFT , LITTLE BIRDIE
- WHITE HANGING HEART T-LIGHT HOLDER
- PARTY BUNTING
- JUMBO BAG RED RETROSPOT
- MEDIUM CERAMIC TOP STORAGE JAR
- RABBIT NIGHT LIGHT

---

## 🌍 Country Analysis

The United Kingdom generated the highest revenue.

Top markets included:

1. United Kingdom
2. Netherlands
3. EIRE
4. Germany
5. France
6. Australia
7. Spain
8. Switzerland
9. Belgium
10. Sweden

---

## 👥 Customer Analysis

Customer purchasing behavior was analyzed using:

- Recency
- Frequency
- Monetary Value
- Total Orders
- Total Spending

---

## 🎯 RFM Analysis

RFM analysis was performed using three important customer metrics:

### Recency

How recently a customer made a purchase.

### Frequency

How frequently a customer made purchases.

### Monetary

How much money a customer spent.

RFM analysis helps identify valuable and loyal customers.

---

## 🤖 Customer Segmentation

K-Means clustering was used to segment customers based on their purchasing behavior.

The segmentation can help identify:

- High-value customers
- Loyal customers
- Regular customers
- Low-value customers
- Customers requiring re-engagement

---

## 🗄️ MySQL Analysis

The cleaned data was loaded into MySQL for SQL-based business analysis.

### Database

```text
ecommerce_analytics
```

### Table

```text
sales
```

SQL analysis includes:

- Total revenue
- Total orders
- Unique customers
- Average order value
- Monthly revenue
- Top products
- Top countries
- Top customers
- Units sold

---

## 📊 Power BI Dashboard

Power BI is used to create an interactive business dashboard.

The dashboard includes:

- Total Revenue
- Total Orders
- Total Customers
- Total Products
- Average Order Value
- Monthly Revenue
- Revenue by Country
- Top Products
- Customer Analysis
- Customer Segmentation

---

## 💡 Business Insights

This analysis can help an e-commerce business:

- Understand sales trends
- Identify profitable products
- Identify important geographical markets
- Understand customer purchasing behavior
- Identify valuable customers
- Improve customer retention
- Create targeted marketing strategies

---

## 🚀 Future Improvements

- Sales forecasting
- Customer churn prediction
- Product recommendation system
- Automated reporting
- Real-time dashboard
- Automated data pipeline

---

## 👨‍💻 Author

**Rahul Boppena**

B.Tech Student | Data Analytics & Machine Learning

---

## ⭐ Skills Demonstrated

Python | Pandas | Data Cleaning | EDA | RFM Analysis | K-Means | SQL | MySQL | Power BI | Data Visualization | Git | GitHub