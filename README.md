 
# 📊 Regional Sales Performance Dashboard | SQL & Power BI

![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow?style=for-the-badge&logo=powerbi)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-blue?style=for-the-badge&logo=postgresql)
![SQL](https://img.shields.io/badge/SQL-Analysis-orange?style=for-the-badge&logo=mysql)
![Status](https://img.shields.io/badge/Project-Completed-success?style=for-the-badge)

## 📌 Project Overview

The **Regional Sales Performance Dashboard** is a data analytics project built using PostgreSQL and Microsoft Power BI.

The main objective of this project is to analyze regional sales performance, identify sales trends, understand order cancellations, and evaluate product performance through SQL queries and an interactive Power BI dashboard.

This project transforms raw sales data into meaningful business insights that help understand sales performance across different regions, categories, and sales agents.

## 🎯 Project Objectives

- Analyze overall sales performance across different regions.
- Identify the most returned products.
- Understand order cancellation patterns.
- Compare sales performance across product categories.
- Track monthly sales trends.
- Build an interactive dashboard with useful KPIs and filters.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Database management |
| pgAdmin 4 | SQL query execution |
| Microsoft Power BI | Dashboard development |
| DAX | Measures and KPI calculations |
| Power Query | Data connection and transformation |
| SQL | Data analysis and extraction |

## 🗄️ Dataset & Database

**Database Name:** RegionalSalesDB

**Main Table:** `regional_sales`

The dataset contains the following fields:

- `order_id`
- `date`
- `customer_id`
- `region`
- `product_name`
- `category`
- `quantity`
- `unit_price`
- `total_amount`
- `order_status`
- `sales_agent`

## 🔍 Part 1 – SQL Analysis

SQL queries were written and executed in PostgreSQL to extract meaningful business insights.

The analysis includes:

- Regional sales performance analysis.
- Sales by product category.
- Order status analysis.
- Monthly sales trend analysis.
- Product return analysis.
- Customer return analysis.
- Sales agent performance analysis.

The SQL analysis helps identify important business patterns and supports the development of the Power BI dashboard.

## 📊 Part 2 – Power BI Dashboard

An interactive **Regional Sales Performance Dashboard 2025** was developed in Power BI.

### 📌 Key Performance Indicators (KPIs)

| KPI | Description |
|---|---|
| 💰 Total Completed Sales | Total sales from completed orders |
| ❌ Total Cancellations | Number of cancelled orders |
| 🛒 Average Order Value | Average value per order |
| 🔄 Most Returned Product | Product with the highest returns |

### 📈 Dashboard Visualizations

**1. Regional Sales Performance**
- Horizontal bar chart.
- Compares completed sales across North, South, East, and West regions.

**2. Monthly Sales Trends**
- Line chart showing monthly sales performance.
- Helps identify sales growth and seasonal patterns.

**3. Region vs Category Heatmap**
- Matrix visualization.
- Compares performance across regions and product categories.
- Conditional formatting highlights differences in performance.

**4. Category Sales Distribution**
- Doughnut chart.
- Displays the contribution of different product categories to total sales.

### 🎛️ Interactive Filters

The dashboard includes three interactive slicers:

- Region
- Category
- Sales Agent

These slicers allow users to explore the data from different business perspectives.

## 📸 Dashboard Preview

![Regional Sales Dashboard](dashboard.png)

*Add your Power BI dashboard screenshot as `dashboard.png` in your GitHub repository.*

## 💡 Key Business Insights

The dashboard helps answer important business questions:

- Which region generates the highest completed sales?
- Which product category contributes the most to revenue?
- How do sales change throughout the year?
- Which product has the highest number of returns?
- How many orders were cancelled?
- How does performance vary across sales agents?

## 🎥 Video Demonstration

Watch the complete project demonstration:

🔗 **Project Demo:** <img width="1161" height="647" alt="image" src="https://github.com/user-attachments/assets/8daa9522-a30c-442c-99e8-f55df0b64b0b" />


The video covers:
- PostgreSQL database and SQL analysis.
- Data connection with Power BI.
- KPI creation using DAX.
- Dashboard visualizations.
- Interactive slicers and filtering.

## 📂 Project Structure

```text
Regional-Sales-Project/
│
├── SQL/
│   └── SalesBottleneck.sql
│
├── PowerBI/
│   └── Regional_Sales_Dashboard.pbix
│
├── Screenshots/
│   └── dashboard.png
│
└── README.md
```

## 🚀 Skills Demonstrated

- SQL Query Writing
- PostgreSQL Database Management
- Data Analysis
- Data Cleaning & Transformation
- DAX Measures
- KPI Development
- Data Visualization
- Dashboard Design
- Business Intelligence
- Analytical Thinking

## 📌 Conclusion

This project demonstrates how SQL and Power BI can be used together to analyze sales data and create an interactive business intelligence solution.

By combining database querying, data analysis, KPI development, and dashboard visualization, the project provides a clear overview of regional sales performance and supports data-driven business decisions.

---

⭐ **If you find this project interesting, feel free to explore the repository!**

**Developed with 💙 using PostgreSQL & Power BI.**
