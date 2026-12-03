# Zepto_Sql_project-

# Zepto SQL Data Analysis Project

##  Project Overview

This project focuses on analyzing Zepto's grocery inventory and product pricing data using SQL and PostgreSQL.

The goal is to explore product categories, pricing patterns, discounts, stock availability, and inventory distribution to generate meaningful business insights.

This project demonstrates practical SQL skills and the ability to transform raw data into actionable insights for business decision-making.

##  Project Objectives

- Analyze product pricing and discount patterns.
- Identify products with the highest and lowest discounts.
- Explore product availability and out-of-stock items.
- Analyze inventory distribution across categories.
- Identify high-value and low-value products.
- Generate insights to support business decisions.

##  Tools & Technologies

- **Database:** PostgreSQL
- **Query Language:** SQL
- **Database Management Tool:** pgAdmin 4
- **Dataset:** Zepto Grocery Dataset (CSV)

##  Dataset Description

The dataset contains information about grocery products, pricing, discounts, and inventory.

Column Names : 

sku_id
category
name
mrp
discount_price
available_quantity
discount_percent
weight_in_gms
out_of_stock
quantity

##  SQL Analysis Performed

The project covers the following SQL concepts:

1. **Data Exploration:** Understanding dataset structure and records.
2. **Data Cleaning:** Handling missing values and checking data consistency.
3. **Aggregations:** Using COUNT(), SUM(), AVG(), MIN(), and MAX().
4. **Filtering:** Using WHERE and HAVING clauses.
5. **Grouping:** Analyzing products by category.
6. **Sorting:** Identifying products based on price and discounts.
7. **Business Analysis:** Extracting useful insights from inventory and pricing data.

##  Key Business Questions

-- 1 Find the top 10 best-value products based on the discount percentage.
-- 2 What are the Products with High MRP but Out of Stock 
-- 3 Calculate Estimated Revenue for each category
-- 4 Find all products where MRP is greater than 500 and discount is less than 15%
-- 5 Identify the top 5 categories offering the highest average discount percentage.
-- 6 Find the price per gram for products above 100gm and sort by best value.
-- 7 Group the products into categories like Low, Medium, Bulk. 
-- 8 What is the Total Inventory  weight pre category 

##  Business Value

The analysis can help understand:

- Product pricing strategies.
- Discount distribution across categories.
- Inventory availability.
- Potential stock management issues.
- Opportunities for better promotional planning.

## Project Structure

``` 
zepto_sql_project/
│
├── dataset/
│   └── zepto.csv
│
├── sql_queries/
│   └── zepto_analysis.sql
│
└── README.md
``` 

## How to Run This Project

1. Clone this repository:

   ```bash
   git clone YOUR_REPOSITORY_URL
   ```

2. Open pgAdmin 4 and create a PostgreSQL database.

   ```sql
   CREATE DATABASE zepto_sql_project;
   ```

3. Connect to the newly created database.

4. Create the Zepto table using the SQL script.

5. Import the CSV dataset into PostgreSQL.

6. Execute the SQL queries to explore and analyze the data.

- GitHub: [Rushi6925](https://github.com/Rushi6925)
- LinkedIn: [Rushikesh Panchariya](https://linkedin.com/in/rushikeshpanchariya)

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.

**This project is part of my journey toward becoming a Data Analyst.**
