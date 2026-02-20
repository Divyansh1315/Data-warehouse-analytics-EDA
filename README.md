# Data Warehouse Analytics – Exploratory Data Analysis (EDA)

## Project Overview
- This project performs structured Exploratory Data Analysis (EDA) on a relational Data Warehouse using SQL.
- The objective was to explore, validate, and analyze warehouse data across fact and dimension tables to extract meaningful business insights.
- The analysis follows a structured approach:
  - Data Validation → Schema Exploration → Dimension Analysis → Magnitude Analysis → KPI Structuring → Advanced Ranking

## Data Warehouse Architecture
- **Fact Table:**
   - gold.fact_sales → Transaction-level sales data

- **Dimension Tables:**
  - gold.dim_customers → Customer attributes
  - gold.dim_products → Product attributes

The warehouse follows a Star Schema structure allowing efficient aggregation and dimensional slicing.

## EDA Breakdown
1. Date & Demographic Validation
- Determined time coverage of sales data
- Identified youngest and oldest customers

2. Database & Schema Exploration
- Explored metadata using information_schema
- Validated table structures and relationships

3. Dimension Exploration
- Customer geographic distribution
- Product hierarchy validation

4. Magnitude Analysis
- Customer distribution by country and gender
- Product distribution by category
- Revenue contribution by category and customer

5. Core KPI Measures
- Total sales revenue
- Total quantity sold
- Average selling price
- Total orders
- Total products
- Total customers
- Active customers

6. Product Ranking Analysis
- Top 5 revenue-generating products
- Bottom 5 performing products
- Window functions using RANK()

## Key Technical Skills Demonstrated
- Data Warehouse navigation
- Fact & dimension modeling understanding
- SQL aggregations (SUM, COUNT, AVG)
- DISTINCT & GROUP BY usage
- JOIN operations
- Cardinality awareness
- Window functions (RANK)
- KPI structuring using UNION ALL

This project demonstrates a production-style analytical workflow:
Validate → Explore → Aggregate → Segment → Rank → Extract Insights.

It reflects strong SQL competency combined with business-driven analytical thinking.
