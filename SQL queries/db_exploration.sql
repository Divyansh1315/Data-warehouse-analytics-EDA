-- DATABASE EXPLORATION

Select * FROM information_schema.tables;

Select * FROM information_schema.columns
where TABLE_NAME = 'dim_customers';

Select * FROM information_schema.columns
where TABLE_NAME = 'dim_products';

Select * FROM information_schema.columns
where TABLE_NAME = 'fact_sales';