-- Dimensions Exploration


--Explore all countries our customers come from
SELECT DISTINCT country FROM gold.dim_customers;


-- Explore ALL categories "The major divisions"
SELECT DISTINCT category, subcategory, product_name FROM gold.dim_products;
