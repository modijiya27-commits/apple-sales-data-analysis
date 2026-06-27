CREATE DATABASE IPHONE;
USE IPHONE;

SHOW TABLES;
SELECT * FROM iphone_sales;
CREATE TABLE PRODUCTS_SALES AS
	SELECT product_name,SUM(units_sold) AS TOTAL_UNITS_SOLD
    FROM iphone_sales GROUP BY product_name ORDER BY TOTAL_UNITS_SOLD DESC;
SELECT * FROM PRODUCTS_SALES LIMIT 5;

/*Apple Watch SE is the top selling product.*/

CREATE TABLE REGION_ANALYSIS AS
SELECT region,SUM(revenue_usd) AS TOTAL_REVENUE 
FROM iphone_sales GROUP BY region ORDER BY TOTAL_REVENUE DESC;

SELECT * FROM REGION_ANALYSIS;

/*Europe contributes to the max revenue generated.*/

CREATE TABLE AGE_GROUP_ANALYSIS AS 
SELECT customer_age_group,SUM(units_sold) AS TOTAL_UNITS_SOLD
FROM iphone_sales GROUP BY customer_age_group ORDER BY TOTAL_UNITS_SOLD DESC;

SELECT * FROM AGE_GROUP_ANALYSIS;

/*The Age group of 45-54 years contributes max to sales.*/


