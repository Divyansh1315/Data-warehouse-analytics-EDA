-- DATE EXPLORATION

-- Find the first and last order date
-- How many years of sales are available?

SELECT
	MIN(order_date) as first_order_date,
	MAX(order_date) as last_order_date,
	DATEDIFF(year,MIN(order_date), MAX(Order_date)) as order_range_years
FROM gold.fact_sales;

-- Find the youngest and oldest customer

SELECT
MIN(birthdate) as oldest_bd,
DATEDIFF(YEAR, MIN(birthdate), getdate()) as oldest_customer,
MAX(birthdate) as youngest_bd,
DATEDIFF(YEAR, MAX(birthdate), getdate()) as youngest_customer
FROM gold.dim_customers;