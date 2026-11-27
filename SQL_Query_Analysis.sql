create database Primeor_Ecommerce_DB;

use Primeor_Ecommerce_DB;
select * from dataset;


  --1. Top 10 Profitable 

SELECT TOP 10 product_name_cleaned,category,sub_category,
    ROUND(SUM(TRY_CAST(profit AS FLOAT)), 2) AS total_profit,
    ROUND(SUM(TRY_CAST(sales AS FLOAT)), 2) AS total_sales
FROM dataset
GROUP BY product_name_cleaned, category, sub_category
ORDER BY total_profit DESC;

    --2.Top 10 customers by sales 

SELECT TOP 10 customer_name,segment,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(TRY_CAST(sales AS FLOAT)), 2) AS total_sales,
    ROUND(SUM(TRY_CAST(profit AS FLOAT)), 2) AS total_profit
FROM dataset
GROUP BY customer_name, segment
ORDER BY total_sales DESC;

   --3.Region-wise total sales 

SELECT
    region,
    ROUND(SUM(TRY_CAST(sales AS FLOAT)), 2) AS total_sales,
    ROUND(SUM(TRY_CAST(profit AS FLOAT)), 2) AS total_profit
FROM dataset
GROUP BY region
ORDER BY total_sales DESC;

  --4.Category-wise average profit 

SELECT
    category,
    ROUND(AVG(TRY_CAST(profit AS FLOAT)), 2) AS avg_profit,
    ROUND(SUM(TRY_CAST(profit AS FLOAT)), 2) AS total_profit
FROM dataset
GROUP BY category
ORDER BY avg_profit DESC;

 --5.Highest discount category

 SELECT
    category,
    ROUND(AVG(TRY_CAST(discount AS FLOAT)), 4) AS avg_discount,
    ROUND(MAX(TRY_CAST(discount AS FLOAT)), 4) AS max_discount
FROM dataset
GROUP BY category
ORDER BY avg_discount DESC;

  --6.Orders with Negative Profit

SELECT
    order_id,
    TRY_CONVERT(DATE, order_date, 105) AS order_date,
    customer_name,
    category,
    product_name_cleaned,
    ROUND(TRY_CAST(sales AS FLOAT), 2) AS sales,
    ROUND(TRY_CAST(discount AS FLOAT), 2) AS discount,
    ROUND(TRY_CAST(profit AS FLOAT), 2) AS profit
FROM dataset
WHERE TRY_CAST(profit AS FLOAT) < 0
ORDER BY profit ASC;

  --7. Monthly Sales Trend

SELECT
    YEAR(TRY_CONVERT(DATE, order_date, 105)) AS order_year,
    MONTH(TRY_CONVERT(DATE, order_date, 105)) AS order_month_num,
    DATENAME(MONTH, TRY_CONVERT(DATE, order_date, 105)) AS order_month,
    ROUND(SUM(TRY_CAST(sales AS FLOAT)), 2) AS monthly_sales,
    ROUND(SUM(TRY_CAST(profit AS FLOAT)), 2) AS monthly_profit
FROM dataset
WHERE TRY_CONVERT(DATE, order_date, 105) IS NOT NULL
GROUP BY
    YEAR(TRY_CONVERT(DATE, order_date, 105)),
    MONTH(TRY_CONVERT(DATE, order_date, 105)),
    DATENAME(MONTH, TRY_CONVERT(DATE, order_date, 105))
ORDER BY order_year, order_month_num;

 --8. Market-wise Revenue Analysis

SELECT
    market,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(TRY_CAST(sales AS FLOAT)), 2) AS total_revenue,
    ROUND(SUM(TRY_CAST(profit AS FLOAT)), 2) AS total_profit
FROM dbo.dataset
GROUP BY market
ORDER BY total_revenue DESC;


  --9. Top-Performing Sub-Categories

SELECT
    category,
    sub_category,
    ROUND(SUM(TRY_CAST(sales AS FLOAT)), 2) AS total_sales,
    ROUND(SUM(TRY_CAST(profit AS FLOAT)), 2) AS total_profit
FROM dataset
GROUP BY category, sub_category
ORDER BY total_profit DESC;


--10. Ship Mode Usage Analysis

SELECT
    ship_mode,
    COUNT(*) AS total_line_items,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(TRY_CAST(sales AS FLOAT)), 2) AS total_sales,
    ROUND(SUM(TRY_CAST(shipping_cost AS FLOAT)), 2) AS total_shipping_cost
FROM dataset
GROUP BY ship_mode
ORDER BY total_orders DESC;



  --1. Which market generates highest revenue?
APAC leads all markets by generating the highest revenue at $3,581,785, outperforming EU ($2,937,166) 
and US ($2,297,022) by a substantial margin. This strong top-line performance highlights APAC as a primary
commercial growth engine with high demand across product lines. Focusing targeted marketing campaigns and 
inventory availability on APAC can further amplify overall revenue growth.

--2. Which categories are least profitable?
Furniture is the least profitable category in terms of total profit at $286,124.88, weighed down 
by a higher average discount (~16.80%) despite strong sales ($4,105,771). Meanwhile, Office Supplies
records the lowest average profit per item at $16.58 (with a total profit of $518,172.58), compared to
Technology, which leads in both total profit ($663,200.15) and average profit ($65.46). 
Reviewing discount rules on Furniture and optimizing margins on Office Supplies offer clear opportunities to lift profitability.

--3. Which shipping mode is most commonly used?
Standard Class is by far the most commonly used shipping mode, accounting for 30,764 records—or 60.00% of all 51,271 entries in the dataset.
It far surpasses Second Class (10,304 records / 20.10%), First Class (7,504 records / 14.64%), and Same Day (2,699 records / 5.26%). 
This shows that customers generally favor cost-effective delivery over faster, higher-cost shipping options.