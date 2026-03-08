SELECT * 
FROM marketing_spend;

SELECT * 
FROM orders;

SELECT * 
FROM products;

-- DATA VALIDATION/CLEANING:

-- 1. Remove Duplicates.
-- 2. Standardize the data.
-- 3. Change datatype from text to date.
-- 4. Null values or blaank values.
-- ------------------------------------

-- 1. Remove Duplicates-- 

-- --1. Table marketing_spend:
-- creating a staging table to work on

SELECT * 
FROM marketing_spend;

CREATE TABLE marketing_spend_staging
LIKE marketing_spend;

SELECT *
FROM marketing_spend_staging;

INSERT INTO marketing_spend_staging
SELECT * FROM marketing_spend;

SELECT * 
FROM marketing_spend_staging;

-- to identify duplicates in (marketing_spend).

SELECT *,
ROW_NUMBER() OVER(
PARTITION BY `month`,platform,spend,impressions,clicks,conversions,revenue_attributed,cpc,cpa,roas)
AS row_num
FROM marketing_spend_staging;

WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY `month`,platform,spend,impressions,clicks,conversions,revenue_attributed,cpc,cpa,roas)
AS row_num
FROM marketing_spend_staging
)
SELECT * FROM duplicate_cte
WHERE row_num >1;

-- There were no duplicates in this table (marketing_spend).
-- -----

-- Table orders
-- creating a staging table to work on

SELECT * 
FROM orders;

CREATE TABLE orders_staging
LIKE orders;

SELECT *
FROM orders_staging;

INSERT INTO orders_staging
SELECT * FROM orders;

SELECT * 
FROM orders_staging;

-- to identify duplicates in (orders_staging).

SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY order_id,customer_id,order_date,`channel`,payment_method,region,items_ordered,primary_category,gross_revenue,
discount_pct,discount_amount,shipping_cost,product_cost,platform_fee,transaction_fee,
returned,refund_amount,net_revenue,total_costs,profit) AS row_num2
FROM orders_staging;

WITH duplicate_cte2 AS 
(
SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY order_id,customer_id,order_date,`channel`,payment_method,region,items_ordered,primary_category,gross_revenue,
discount_pct,discount_amount,shipping_cost,product_cost,platform_fee,transaction_fee,
returned,refund_amount,net_revenue,total_costs,profit) AS row_num2
FROM orders_staging
)
SELECT * 
FROM duplicate_cte2
WHERE row_num2 >1;

-- There were no duplicates in this table either (orders).
-------

-- Table products:
-- creating a staging table to work on

SELECT * 
FROM products;

CREATE TABLE products_staging
LIKE products;

SELECT *
FROM products_staging;

INSERT INTO products_staging
SELECT * FROM products;

SELECT * 
FROM products_staging;

-- to identify duplicates in (products_staging).

SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY product_id,product_name,category,sub_category,unit_cost,selling_price,
shipping_cost_per_unit,weight_lbs,supplier) 
AS row_num3
FROM products_staging;

WITH duplicate_cte3 AS 
(
SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY product_id,product_name,category,sub_category,unit_cost,selling_price,
shipping_cost_per_unit,weight_lbs,supplier) 
AS row_num3
FROM products_staging
)
SELECT * 
FROM duplicate_cte3
WHERE row_num3 >1;

-- There were no duplicates in this table either (products)
-- There were no duplicates found in all three tables.
-- ----------------------------------------------------------------------

-- 2. Standardize the data:
-- Table marketing_spend_staging:

SELECT *
FROM marketing_spend_staging;

SELECT DISTINCT (platform)
FROM marketing_spend_staging;

-- ------------------------
-- TABLE orders_staging:

SELECT *
FROM orders_staging;

SELECT DISTINCT (`channel`)
FROM orders_staging;

SELECT DISTINCT (payment_method)
FROM orders_staging;

SELECT DISTINCT (region)
FROM orders_staging;

SELECT DISTINCT (primary_category)
FROM orders_staging;
-- -----------------------------------
-- TABLE products_staging:

SELECT *
FROM products_staging;

SELECT DISTINCT (product_name)
FROM products_staging;

SELECT DISTINCT (category)
FROM products_staging;

SELECT DISTINCT (sub_category)
FROM products_staging;

SELECT DISTINCT (supplier)
FROM products_staging;

SELECT DISTINCT (product_name)
FROM products_staging;

-- -----------------------------------------------

-- 3. Change datatype from text to date.

-- now for date in table (marketing_spend_staging)
-- to change datatype from text to date and adding day:

SELECT * 
FROM marketing_spend_staging;

SELECT DISTINCT `month`
FROM marketing_spend_staging;

SELECT `month`, LENGTH(`month`) AS length
FROM marketing_spend_staging;

ALTER TABLE marketing_spend_staging
ADD COLUMN month_date DATE;

UPDATE marketing_spend_staging
SET month_date = STR_TO_DATE(CONCAT(`month`, '-01'), '%Y-%m-%d');

SELECT *
FROM marketing_spend_staging
WHERE month_date IS NULL;

ALTER TABLE marketing_spend_staging
DROP COLUMN `month`;

ALTER TABLE marketing_spend_staging
CHANGE month_date `month` DATE;

ALTER TABLE marketing_spend_staging
MODIFY `month` DATE FIRST;

SELECT * 
FROM marketing_spend_staging;
-- --------------------------------

-- now for date in table (orders_staging)
-- to change datatype from text to date:

SELECT *
FROM orders_staging;

ALTER TABLE orders_staging
ADD COLUMN order_date_clean DATE;

UPDATE orders_staging
SET order_date_clean = STR_TO_DATE(order_date ,'%Y-%m-%d');

SELECT order_date, order_date_clean
FROM orders_staging;

ALTER TABLE orders_staging
DROP COLUMN order_date;

ALTER TABLE orders_staging
CHANGE order_date_clean order_date DATE;

ALTER TABLE orders_staging
MODIFY order_date DATE AFTER customer_id;

SELECT *
FROM orders_staging;
-- ----------------------------------------------

-- 4. Null values or blaank values:

-- checking null and blanks in table marketing_spend_staging:

-- NULLS:

SELECT COUNT(*) 
FROM marketing_spend_staging;

SELECT
    SUM(CASE WHEN `month` IS NULL THEN 1 ELSE 0 END) AS month_nulls,
    SUM(CASE WHEN platform IS NULL THEN 1 ELSE 0 END) AS channel_nulls,
    SUM(CASE WHEN spend IS NULL THEN 1 ELSE 0 END) AS spend_nulls,
    SUM(CASE WHEN impressions IS NULL THEN 1 ELSE 0 END) AS impressions_nulls,
    SUM(CASE WHEN clicks IS NULL THEN 1 ELSE 0 END) AS clicks_nulls,
    SUM(CASE WHEN conversions IS NULL THEN 1 ELSE 0 END) AS conversions_nulls,
    SUM(CASE WHEN revenue_attributed IS NULL THEN 1 ELSE 0 END) AS revenue_attributed_nulls,
    SUM(CASE WHEN cpc IS NULL THEN 1 ELSE 0 END) AS cpc_nulls,
    SUM(CASE WHEN cpa IS NULL THEN 1 ELSE 0 END) AS cpa_nulls,
    SUM(CASE WHEN roas IS NULL THEN 1 ELSE 0 END) AS roas_nulls
FROM marketing_spend_staging;

-- BLANKS:

SELECT COUNT(*)
FROM marketing_spend_staging
WHERE platform IS NULL OR platform = '';

-- ----------------------------------------------
-- checking null and blanks in table orders_staging:


SELECT COUNT(*) 
FROM orders_staging;

SELECT
    SUM(CASE WHEN items_ordered IS NULL THEN 1 ELSE 0 END) AS items_ordered_nulls,
    SUM(CASE WHEN gross_revenue IS NULL THEN 1 ELSE 0 END) AS gross_revenue_nulls,
    SUM(CASE WHEN discount_pct IS NULL THEN 1 ELSE 0 END) AS discount_pct_nulls,
    SUM(CASE WHEN discount_amount IS NULL THEN 1 ELSE 0 END) AS discount_amount_nulls,
    SUM(CASE WHEN shipping_cost IS NULL THEN 1 ELSE 0 END) AS shipping_cost_nulls,
    SUM(CASE WHEN product_cost IS NULL THEN 1 ELSE 0 END) AS product_cost_nulls,
    SUM(CASE WHEN platform_fee IS NULL THEN 1 ELSE 0 END) AS platform_fee_nulls,
    SUM(CASE WHEN transaction_fee IS NULL THEN 1 ELSE 0 END) AS transaction_fee_nulls,
    SUM(CASE WHEN refund_amount IS NULL THEN 1 ELSE 0 END) AS refund_amount_nulls,
    SUM(CASE WHEN net_revenue IS NULL THEN 1 ELSE 0 END) AS net_revenue_nulls,
    SUM(CASE WHEN total_costs IS NULL THEN 1 ELSE 0 END) AS total_costs_nulls,
	SUM(CASE WHEN profit IS NULL THEN 1 ELSE 0 END) AS profit_nulls

FROM orders_staging;

-- BLANKS:

SELECT COUNT(*)
FROM orders_staging
WHERE order_id IS NULL OR order_id = '';

SELECT COUNT(*)
FROM orders_staging
WHERE customer_id IS NULL OR customer_id = '';

SELECT COUNT(*)
FROM orders_staging
WHERE `channel` IS NULL OR `channel` = '';

SELECT COUNT(*)
FROM orders_staging
WHERE payment_method IS NULL OR payment_method = '';

SELECT COUNT(*)
FROM orders_staging
WHERE region IS NULL OR region = '';

SELECT COUNT(*)
FROM orders_staging
WHERE primary_category IS NULL OR primary_category = '';

SELECT COUNT(*)
FROM orders_staging
WHERE returned IS NULL OR returned = '';

-- ------------------------------------------------------------
-- checking null and blanks in table products_staging:


SELECT COUNT(*) 
FROM products_staging;

SELECT
    SUM(CASE WHEN unit_cost IS NULL THEN 1 ELSE 0 END) AS unit_cost_nulls,
    SUM(CASE WHEN selling_price IS NULL THEN 1 ELSE 0 END) AS selling_price_nulls,
    SUM(CASE WHEN shipping_cost_per_unit IS NULL THEN 1 ELSE 0 END) AS shipping_cost_per_unit_nulls,
    SUM(CASE WHEN weight_lbs IS NULL THEN 1 ELSE 0 END) AS weight_lbs_nulls
FROM products_staging;


-- BLANKS:

SELECT COUNT(*)
FROM products_staging
WHERE product_id IS NULL OR product_id = '';

SELECT COUNT(*)
FROM products_staging
WHERE product_name IS NULL OR product_name = '';

SELECT COUNT(*)
FROM products_staging
WHERE category IS NULL OR category = '';

SELECT COUNT(*)
FROM products_staging
WHERE sub_category IS NULL OR sub_category = '';

SELECT COUNT(*)
FROM products_staging
WHERE supplier IS NULL OR supplier = '';
-- -------------------------------------------------------------------------------

-- Verify that order-level costs add up correctly
-- (product cost + shipping + fees = total costs).

SELECT * FROM orders_staging;

SELECT 
    order_id,
    product_cost,
    shipping_cost,
    platform_fee,
    transaction_fee,
    total_costs,
    ROUND(product_cost + shipping_cost + platform_fee + transaction_fee, 2) AS calculated_total,
    ROUND((product_cost + shipping_cost + platform_fee + transaction_fee) - total_costs, 2) AS difference
FROM orders_staging;


SELECT *
FROM orders_staging
WHERE ABS(
    total_costs - 
    (product_cost + shipping_cost + platform_fee + transaction_fee)
) > 0.01;

-- Verified____
-- --------------------------------------------------------------------------

-- ANALYSIS:

/*Q1: What is the average profit margin by product category?
Which categories are the most and least profitable, and what is driving 
the difference (product cost, shipping, returns, or discounts)?*/

SELECT * FROM orders_staging;

ALTER TABLE orders_staging
RENAME COLUMN primary_category TO category;

-- Average profit margin by category:

SELECT 
    category,
    ROUND(SUM(net_revenue),2) AS total_revenue,
    ROUND(SUM(total_costs),2) AS total_costs,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND(SUM(profit) / SUM(net_revenue) * 100,2) AS profit_margin
FROM orders_staging
GROUP BY category
ORDER BY profit_margin DESC;

-- Most profitable category:

SELECT 
    category,
    ROUND(SUM(net_revenue),2) AS total_revenue,
    ROUND(SUM(total_costs),2) AS total_costs,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND(SUM(profit) / SUM(net_revenue) * 100,2) AS profit_margin
FROM orders_staging
GROUP BY category
ORDER BY profit_margin DESC
LIMIT 1;

-- Least profitable category:

SELECT 
    category,
    ROUND(SUM(net_revenue),2) AS total_revenue,
    ROUND(SUM(total_costs),2) AS total_costs,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND(SUM(profit) / SUM(net_revenue) * 100,2) AS profit_margin
FROM orders_staging
GROUP BY category
ORDER BY profit_margin ASC
LIMIT 1;

-- Identifying what is driving the Difference:

SELECT category,
COUNT(*) AS total_orders,
    
SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END)
AS returned_orders,
    
ROUND(SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100,2)
AS return_rate,

ROUND(AVG(product_cost),2) AS avg_product_cost,
ROUND(AVG(shipping_cost),2) AS avg_shipping_cost,
ROUND(AVG(refund_amount),2) AS avg_refund_amount,
ROUND(AVG(discount_amount),2) AS avg_discount_amount,
ROUND(AVG(discount_pct),2) AS avg_discount_pct

FROM orders_staging
GROUP BY category
ORDER BY avg_product_cost DESC;
-- -------------------------------------------------------

/*Q1: How does profitability differ across sales channels
 (Website, Mobile App, Marketplace, Social Commerce)? 
 Which channel has the best and worst profit per order
 after accounting for platform fees?*/
 
 
 SELECT
    `channel`,
    ROUND(SUM(net_revenue - product_cost - shipping_cost - refund_amount - discount_amount - platform_fee),2)
    AS total_profit,
    COUNT(*) AS total_orders,
    ROUND(SUM(net_revenue - product_cost - shipping_cost - refund_amount - discount_amount - platform_fee)/COUNT(*),2)
    AS profit_per_order
FROM orders_staging
GROUP BY `channel`
ORDER BY profit_per_order DESC;

SELECT * FROM orders_staging;

-- --------------------------------------------------------------------

/*Q3: What is the return rate by category and channel?
Estimate how much total revenue was lost to returns over
the analysis period.*/

SELECT * FROM orders_staging;

SELECT 
    category,
    `channel`,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN returned='Yes' THEN 1 ELSE 0 END) AS returned_orders,
    ROUND(
        SUM(CASE WHEN returned='Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100
    , 2) AS return_rate,
    ROUND(
        SUM(CASE WHEN returned='Yes' THEN gross_revenue ELSE 0 END)
    , 2) AS revenue_lost
FROM orders_staging
GROUP BY category, `channel`
ORDER BY return_rate DESC, revenue_lost DESC;

-- -------------------------------------------------------------------------------

/*Q4: Analyze the marketing spend data:
Which advertising platform delivers the best
ROAS (Return on Ad Spend)? 
Are there any platforms where the company 
is spending money but not getting a positive return?*/


SELECT * FROM marketing_spend_staging;


SELECT 
    platform,
    ROUND(SUM(spend),2) AS total_spend,
    ROUND(SUM(revenue_attributed),2) AS total_revenue,
    ROUND(SUM(revenue_attributed) / SUM(spend), 2) AS roas,
    CASE 
        WHEN ROUND(SUM(revenue_attributed) / SUM(spend), 2) < 1 THEN 'Loss'
        ELSE 'Profit'
    END AS performance
FROM marketing_spend_staging
GROUP BY platform
ORDER BY roas DESC;

-- -----------------------------------------------------

/*Q5: If the CEO asked you to cut 20% of the marketing budget,
which platforms and months would you recommend reducing spend on? 
Support your recommendation with data.*/


SELECT 
    platform,
    MONTHNAME(`month`) AS month_name,
    SUM(spend) AS total_spend,
    SUM(revenue_attributed) AS total_revenue,
    ROUND(SUM(revenue_attributed) / SUM(spend), 2) AS roas
FROM marketing_spend_staging
GROUP BY platform, (`month`)
ORDER BY platform, (`month`);


SELECT 
    platform,
    MONTHNAME(`month`) AS month_name,
    SUM(spend) AS total_spend,
    SUM(revenue_attributed) AS total_revenue,
    ROUND(SUM(revenue_attributed) / SUM(spend), 2) AS roas
FROM marketing_spend_staging
WHERE platform= 'Email marketing'
GROUP BY platform, (`month`)
ORDER BY roas ASC;

-- -----------------------------------------------------------

-- Completed.