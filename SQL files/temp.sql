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


drop table sample_superstore;