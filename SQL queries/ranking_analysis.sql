-- Which 5 products generate the highest revenue?
SELECT TOP 5
p.product_name,
SUM(s.sales_amount) as revenue
FROM gold.fact_sales s
LEFT JOIN gold.dim_products p
ON p.product_key = s.product_key
GROUP BY p.product_name
ORDER BY SUM(s.sales_amount) DESC;


-- What are the 5 worst performing products in terms of sales?
SELECT TOP 5
p.product_name,
SUM(s.sales_amount) as revenue
FROM gold.fact_sales s
LEFT JOIN gold.dim_products p
ON p.product_key = s.product_key
GROUP BY p.product_name
ORDER BY SUM(s.sales_amount);


-- Second approach using window functions

SELECT *
FROM (SELECT
p.product_name,
SUM(s.sales_amount) as revenue,
RANK() OVER(ORDER BY SUM(s.sales_amount) DESC) as rank_products
FROM gold.fact_sales s
LEFT JOIN gold.dim_products p
ON p.product_key = s.product_key
GROUP BY p.product_name) t
WHERE rank_products <= 5;