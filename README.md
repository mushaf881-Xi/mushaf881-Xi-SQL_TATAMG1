# Tata 1mg – Business Analytics Using SQL

## Project Overview
This is an independent SQL business analytics project based on a simulated healthcare e-commerce dataset inspired by the Tata 1mg business model.

The objective is to solve business problems using MySQL and extract insights related to orders, revenue, delivery performance, and product category sales.

**Disclaimer:** This project uses simulated data for educational purposes. It is not affiliated with or endorsed by Tata 1mg.

## Business Problems Solved

### 1. Order Performance Analysis
- Calculated total orders and delivered orders for October 2026.
- Analysed revenue and average order value (AOV).

### 2. City-wise Order Analysis
- Identified the top 10 cities based on order volume.
- Calculated each city's percentage contribution to total orders.

### 3. Express Delivery Performance
- Analysed express orders across cities.
- Calculated the percentage of express orders delivered after 60 minutes.

### 4. Year-over-Year Sales Analysis
- Compared Fever & Cold category sales between September–October 2025 and September–October 2026.
- Analysed regional sales growth.

## Database Overview
The dataset includes simulated information about:
- Customers
- Orders
- Order items
- Products
- Cities
- Consultations
- Lab bookings
- Phlebotomists
- Lab tests

## Tools & Technologies
- MySQL
- SQL
- MySQL Workbench

## SQL Concepts Used
- SELECT, WHERE, ORDER BY
- Aggregate functions
- GROUP BY and HAVING
- JOINs
- CASE WHEN
- Common Table Expressions (CTEs)
- Subqueries
- Date and time functions

## Repository Structure

```text
tata-1mg-business-analytics/
├── README.md
├── sql/
│   ├── 01_database_setup.sql
│   └── 02_business_analysis.sql
├── presentation/
│   └── Tata_1mg_SQL_Project_Overview.pptx
└── results/
    └── query_output_screenshots/
```

## How to Run the Project
1. Install MySQL and open MySQL Workbench.
2. Run `01_database_setup.sql.sql` to create and populate the database.
3. Run `02_business_analysis.sql.sql` to execute the analytical queries.
4. Review the query outputs.

**Important:** The database setup script drops and recreates `tata1mg_db`. Run it only in an environment where replacing that database is safe.

## Project Status
- [x] First four business problems completed.
- [ ] Remaining business problems in progress.

More SQL analyses and business insights will be added as the project develops.
