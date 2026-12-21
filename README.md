# 🛒 E-Commerce Business Analytics | End-to-End Data Analytics Project

## 📌 Project Overview

This project focuses on analyzing an e-commerce business using real-world transactional data to uncover meaningful business insights and support data-driven decision-making.

The project follows an end-to-end data analytics workflow, starting from data extraction and data quality validation using PostgreSQL, followed by exploratory data analysis and visualization using Python, and finally developing an interactive business intelligence dashboard using Power BI.

The analysis covers sales performance, customer behavior, product categories, payment methods, seller performance, customer reviews, and delivery efficiency.

## 🎯 Business Objectives

- Analyze overall e-commerce sales and revenue performance.
- Identify top-performing product categories.
- Understand customer purchasing behavior and repeat purchases.
- Evaluate payment method preferences.
- Analyze seller performance.
- Measure customer satisfaction through review scores.
- Evaluate delivery performance and identify late deliveries.
- Build an interactive dashboard for business monitoring.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Data storage, cleaning, validation and SQL analysis |
| Python | Exploratory Data Analysis (EDA) |
| Pandas | Data manipulation and analysis |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| SQLAlchemy | Database connectivity |
| Power BI | Interactive dashboard development |
| Jupyter Notebook | Python analysis environment |
| GitHub | Project documentation and version control |

## 📂 Dataset Information

**Dataset:**
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The dataset contains approximately 100,000 orders from a Brazilian e-commerce platform, covering the period from 2016 to 2018.

It consists of nine CSV files:

1. Customers
2. Orders
3. Order Items
4. Order Payments
5. Order Reviews
6. Products
7. Sellers
8. Geolocation
9. Product Category Translation

The data was imported into PostgreSQL under the `raw` schema for analysis.

## 🔄 Project Workflow

### 1. Data Collection & Database Setup
- Collected the Brazilian E-Commerce public dataset.
- Imported nine CSV files into PostgreSQL.
- Organized the source tables under the raw schema.
- Established relationships between relevant tables.

### 2. Data Quality & Validation
- Checked table row counts.
- Identified missing values.
- Reviewed duplicate and inconsistent records.
- Validated date fields and data types.
- Examined data quality issues before analysis.

### 3. SQL Analysis – PostgreSQL

Performed business-focused SQL analysis using:

- SELECT, WHERE, GROUP BY and HAVING
- Aggregate functions
- JOIN operations
- Subqueries and CTEs
- Window functions
- LAG() for month-over-month analysis
- RANK() and ranking functions
- Customer segmentation
- Product and seller performance analysis

### 4. Python – Exploratory Data Analysis

Used Python to perform:

- Monthly revenue analysis
- Order trend analysis
- Product category performance analysis
- Payment method analysis
- Customer segmentation
- Seller performance analysis
- Customer review analysis
- Delivery performance analysis

Created visualizations using Pandas, Matplotlib and Seaborn.

### 5. Power BI – Interactive Dashboard

The interactive Power BI dashboard provides insights into e-commerce business performance, including revenue trends, customer segmentation, payment analysis, delivery performance, and customer reviews.

**Download Power BI Dashboard (.pbix):**

[Click here to download the E-Commerce Power BI Dashboard](https://drive.google.com/file/d/1G0WUpKzfaE0ep4AQKdp_rm7QlfIztx11/view?usp=sharing)

*Note: Download the PBIX file and open it using Microsoft Power BI Desktop.*

Developed an interactive dashboard to monitor key business metrics.

**Key Performance Indicators (KPIs):**
- Total Revenue
- Total Orders
- On-Time Delivery Rate

**Dashboard Visualizations:**
- Monthly Revenue Trend
- Delivery Status Distribution
- Top 5 Product Categories
- Customer Segmentation
- Revenue by Payment Method
- Customer Review Score Analysis

**Interactive Filters:**
- Month
- Payment Type
- Order Status

## 📊 Key Business Insights

| Metric | Result |
|---|---:|
| Total Orders | 99,441 |
| Total Item Revenue | R$13,591,643.70 |
| Average Order Value | R$137.75 |
| Delivered Orders | 96,478 |
| On-Time Deliveries | 88,644 |
| Late Deliveries | 7,834 |
| On-Time Delivery Rate | 91.88% |
| Average Delivery Time | 12.56 days |
| Average Review Score | 4.09 / 5 |
| Positive Reviews (4–5 stars) | 77.07% |

### Important Findings

- Health & Beauty was the highest-revenue product category in the category analysis.
- Credit cards were a major payment method.
- Customer reviews showed an average rating of 4.09 out of 5.
- Approximately 91.88% of delivered orders reached customers on or before the estimated delivery date.
- Delivery delays and customer retention are important areas for further business improvement.

## 💡 Business Recommendations
1. **Improve Customer Retention:** Introduce loyalty programs and personalized offers to encourage repeat purchases.
2. **Optimize Delivery Operations:** Investigate late deliveries and improve logistics coordination.
3. **Strengthen Top Categories:** Focus marketing strategies on high-performing product categories.
4. **Improve Customer Experience:** Monitor customer feedback and address recurring complaints.
5. **Support Seller Performance:** Identify operational gaps and help sellers improve service quality.

## 🔮 Future Enhancements
The project can be further enhanced with the following improvements:
- **Real-Time Data Integration:** Connect live e-commerce data sources for continuous business monitoring.
- **Advanced Customer Segmentation:** Apply RFM analysis and machine learning techniques to identify valuable customer groups.
- **Sales Forecasting:** Implement time-series forecasting models to predict future sales and revenue trends.
- **Customer Churn Prediction:** Develop predictive models to identify customers who are likely to stop purchasing.
- **Product Recommendation System:** Build personalized product recommendations based on customer purchasing behavior.
- **Advanced Dashboard:** Enhance the Power BI dashboard with additional KPIs, drill-through pages, and advanced analytics.
- **Automated Reporting:** Automate data refresh and scheduled business performance reports.

These enhancements will help transform the project into a more advanced, scalable, and predictive business analytics solution.

## 📁 Project Structure
```text
E-Commerce-Business-Analytics/
│
├── data/
│   └── Dataset CSV files
│
├── notebooks/
│   └── Python EDA Notebook
│
├── sql/
│   └── SQL Analysis Queries
│
├── reports/
│   └── Analysis Output CSV Files
│
├── dashboard/
│   └── Power BI Dashboard (.pbix)
│
└── README.md
```

*Note: Update the folder structure to match the actual files uploaded to this repository.*

## ⚠️ Data Definitions & Limitations
- Revenue represents the sum of product item prices and excludes freight charges, discounts, refunds and profit calculations.
- Average Order Value is calculated using item revenue divided by distinct orders containing item rows.
- On-time delivery rate is calculated among delivered orders with valid delivery and estimated delivery dates.
- The dataset covers 2016–2018, and September 2018 is an incomplete final month.
- Customer retention metrics use `customer_unique_id` to identify customers across orders.

## 🚀 Skills Demonstrated
- SQL Query Development
- Data Cleaning & Validation
- Exploratory Data Analysis
- Data Visualization
- Business Intelligence
- KPI Development
- Customer Segmentation
- Business Problem Solving
- Analytical Thinking

## 👩‍💻 Author
**Ragavi Mathivanan**

Aspiring Data Analyst | Engineering Student
**Technical Skills:** SQL | Excel | Python | Power BI | Tableau
**GitHub:** [github.com/ragavimathivanan](https://github.com/ragavimathivanan)

---
⭐ If you find this project interesting, feel free to explore the repository and share your feedback.

**Thank you for visiting!**
