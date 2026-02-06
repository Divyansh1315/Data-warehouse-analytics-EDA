-- Measures Exploration

-- Find the total sales
SELECT SUM(sales_amount) as total_sales
FROM gold.fact_sales;

-- Find how many items are sold
SELECT SUM(quantity) as total_quantity
FROM gold.fact_sales;

-- Find the average selling price
SELECT AVG(sales_amount) as avg_selling_price
FROM gold.fact_sales;

-- Find the total number of orders
SELECT COUNT(DISTINCT order_number) as total_num_of_orders
FROM gold.fact_sales;

-- Find the total number of products
SELECT COUNT(product_id) as total_products
FROM gold.dim_products;

-- Find the total number of customers
SELECT COUNT(customer_id) as total_customers
FROM gold.dim_customers;

-- Find the total number of customers that has placed an order
SELECT COUNT(DISTINCT customer_key) as total_customers
FROM gold.fact_sales;

-----------------------------------------------------------------

SELECT 'total_sales' as measure_name, SUM(sales_amount) as measure_value FROM gold.fact_sales
UNION ALL
SELECT 'total_quantity' as measure_name, SUM(quantity) as measure_value FROM gold.fact_sales
UNION ALL
SELECT 'avg_sales' as measure_name, AVG(sales_amount) as measure_value FROM gold.fact_sales
UNION ALL
SELECT 'total_orders' as measure_name, COUNT(DISTINCT order_number) as measure_value FROM gold.fact_sales
UNION ALL
SELECT 'total_products' as measure_name, COUNT(product_id) as measure_value FROM gold.dim_products
UNION ALL
SELECT 'total_customers' as measure_name, COUNT(customer_id) as measure_value FROM gold.dim_customers;

-- Measures_name and measure value shown in two different columns 
-- like a table is something small and new that I learnt in this project.