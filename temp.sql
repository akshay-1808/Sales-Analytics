CREATE DATABASE sales_analytics;
USE sales_analytics;


CREATE TABLE superstore_sales (
    row_id INT,
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(100),
    customer_id VARCHAR(50),
    customer_name VARCHAR(150),
    segment VARCHAR(100),
    country VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(100),
    sub_category VARCHAR(100),
    product_name TEXT,
    sales DECIMAL(12,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(12,2)
);

select * from superstore;
use sales_analytics;
describe superstore;
ALTER TABLE superstore
MODIFY profit double;

-- Change the date
UPDATE superstore
SET ship_date = STR_TO_DATE(ship_date, '%d-%m-%Y');

-- Remove the $ sign from profit and sales
UPDATE superstore
SET profit = REPLACE(profit, '$', '');
UPDATE superstore
SET sales = REPLACE(sales, '$', '');
update superstore
set profit = replace(profit, ' ', '');
alter table superstore
modify profit double;
UPDATE superstore
SET profit = TRIM(profit);  -- function used to remove the spaces
SELECT profit, LENGTH(profit), HEX(profit)
FROM superstore
WHERE row_id = 231;
UPDATE superstore
SET profit = TRIM(REPLACE(REPLACE(REPLACE(profit, '$', ''), '₹', ''), ',', ''));
SELECT profit
FROM superstore
WHERE row_id = 231;
ALTER TABLE superstore
MODIFY profit DOUBLE;

-- Casting into new column and replacing values
SELECT row_id, profit
FROM superstore
WHERE TRIM(REPLACE(REPLACE(REPLACE(profit, '$', ''), '₹', ''), ',', '')) = '-';
UPDATE superstore
SET profit = NULL
WHERE TRIM(REPLACE(REPLACE(REPLACE(profit, '$', ''), '₹', ''), ',', '')) = '-';
UPDATE superstore
SET profit_new =
CASE
  WHEN TRIM(REPLACE(REPLACE(REPLACE(profit, '$', ''), '₹', ''), ',', ''))
       REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
  THEN CAST(TRIM(REPLACE(REPLACE(REPLACE(profit, '$', ''), '₹', ''), ',', '')) AS DOUBLE)
  ELSE NULL
END;
SELECT row_id, profit
FROM superstore
WHERE profit_new IS NULL
  AND profit IS NOT NULL;
  
ALTER TABLE superstore DROP COLUMN profit;

ALTER TABLE superstore CHANGE profit_new profit DOUBLE;


-- Check for all the null values
SELECT
  SUM(order_id IS NULL) AS null_order_id,
  SUM(order_date IS NULL) AS null_order_date,
  SUM(sales IS NULL) AS null_sales,
  SUM(profit IS NULL) AS null_profit,
  SUM(quantity IS NULL) AS null_quantity
FROM superstore;

select row_id, order_id, profit from superstore where profit is NULL;

-- KPI query
SELECT
  ROUND(SUM(sales), 2) AS total_sales,
  ROUND(SUM(profit), 2) AS total_profit,
  SUM(quantity) AS total_quantity,
  COUNT(DISTINCT order_id) AS total_orders,
  COUNT(DISTINCT customer_id) AS total_customers
FROM superstore;


drop table sample_superstore;