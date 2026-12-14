# E-Commerce Sales & Data Analytics

An end-to-end data analytics project that analyzes e-commerce sales data using PostgreSQL, Microsoft Excel, and Power BI.

## Project Overview

This project demonstrates a practical data analytics workflow, starting with relational database creation and data validation, followed by SQL-based analysis, Excel reporting, and interactive Power BI dashboard development.

The goal is to extract meaningful business insights about customers, products, orders, sales performance, and payment methods.

## Technologies Used

- PostgreSQL 18 – Database creation, data storage, SQL queries, joins, aggregations, CTEs, window functions, and views.
- Microsoft Excel – Data validation, formulas, PivotTables, and charts.
- Microsoft Power BI – Data modeling, DAX measures, interactive dashboard, and slicers.
- Git & GitHub – Version control and project documentation.

## Database Structure

The project uses six relational tables:

1. Customers
2. Categories
3. Products
4. Orders
5. Order Items
6. Payments

## Dataset

The project uses sample e-commerce data containing:

| Table | Records |
|---|---:|
| Customers | 30 |
| Categories | 6 |
| Products | 30 |
| Orders | 100 |
| Order Items | 300 |
| Payments | 100 |
| **Total** | **566** |

## Project Workflow

### 1. Database Development
- Created a PostgreSQL database.
- Designed six relational tables.
- Implemented primary keys and foreign keys.
- Applied constraints for data integrity.
- Inserted sample records.

### 2. SQL Analysis
- Filtering, sorting, and aggregation.
- GROUP BY and HAVING.
- INNER JOIN and LEFT JOIN.
- Subqueries and Common Table Expressions (CTEs).
- Window functions and ranking.
- Created analytical SQL views.
- Performed data validation.

### 3. Excel Analysis
- Imported database tables into Excel.
- Performed duplicate and missing-value checks.
- Used formulas for business metrics.
- Created PivotTables and PivotCharts.
- Analyzed category performance, top products, order statuses, cities, and payment methods.

### 4. Power BI Dashboard
- Imported and modeled relational data.
- Created relationships between tables.
- Developed DAX measures.
- Built KPI cards and interactive charts.
- Added slicers for date, city, category, and order status.
- Validated dashboard interactions.

## Key Business Metrics

- Total Orders
- Total Customers
- Total Products
- Units Sold
- Total Order Value
- Order Value Excluding Cancelled Orders
- Average Order Value
- Cancellation Rate
- Successful Payments
- Successful Payment Amount

## Dashboard Insights

The dashboard enables analysis of:

- Monthly order value trends.
- Order status distribution.
- Revenue by product category.
- Top 10 best-selling products.
- Order value by customer city.
- Successful payments by payment method.

## Project Structure

```text
ecommerce-sales-analysis/
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_sample_data.sql
│   ├── 04_data_validation.sql
│   ├── 05_basic_queries.sql
│   ├── 06_advanced_sql.sql
│   └── 07_final_sql_validation.sql
│
├── data/
│   ├── raw/
│   │   └── sql_exports/
│   └── cleaned/
│
├── excel/
│   └── ecommerce_sales_analysis.xlsx
│
├── powerbi/
│   └── ecommerce_sales_dashboard.pbix
│
├── reports/
│
├── .gitignore
└── README.md
```

## Learning Outcomes

- Relational database design and management.
- Writing analytical SQL queries.
- Data validation and quality checks.
- Excel-based data analysis and reporting.
- Power BI data modeling and DAX.
- Building interactive business dashboards.
- Understanding an end-to-end data analytics workflow.