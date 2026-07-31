CREATE DATABASE coffee_shop_db;
USE coffee_shop_db;

-- Total Sales 
SELECT SUM(total_sales) AS total_revenue
FROM coffee_shop_sales;

-- Total Sales 
SELECT CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Total_Revenue_INR
FROM coffee_shop_sales;

-- Total Number of Transactions
SELECT COUNT(transaction_id) AS total_transactions 
FROM coffee_shop_sales; 
-- Total Quantity Sold
SELECT SUM(transaction_qty) AS total_quantity
FROM coffee_shop_sales;

-- Total Orders 
SELECT COUNT(transaction_id) AS TotalOrders
FROM coffee_shop_sales; 

-- Monthly Revenue 
SELECT
    month_name,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY month_name
ORDER BY SUM(total_sales) DESC;

-- Sales by Store 
SELECT
    store_location,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY store_location
ORDER BY SUM(total_sales) DESC;

-- -------------------------------------------------------------------------------------
--  Products ---------------------------

-- Product  Sales
SELECT
    product_type,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY product_type
ORDER BY SUM(total_sales) DESC;

-- Top 10 Products by Revenue 
SELECT
    product_detail,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY product_detail
ORDER BY SUM(total_sales) DESC
LIMIT 10;

-- Bottom 10 Products by Revenue 
SELECT
    product_detail,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY product_detail
ORDER BY SUM(total_sales) ASC
LIMIT 10;

--  Sales by Category 
SELECT
    product_category,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY product_category
ORDER BY SUM(total_sales) DESC;

--  Sales by Time Slot (USD)
SELECT
    time_slot,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY time_slot
ORDER BY SUM(total_sales) DESC;

-- Weekday vs Weekend Sales 
SELECT
weekday_or_weekend,
CONCAT('$', FORMAT(SUM(total_sales) , 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY weekday_or_weekend;

--  Seasonal Sales
SELECT
season,
CONCAT('$', FORMAT(SUM(total_sales) , 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY season;

--  Sales  (Store wise)
SELECT
    store_location,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY store_location
ORDER BY SUM(total_sales) DESC;

-- Sales Shift Analysis
SELECT
sales_shift,
CONCAT('$', FORMAT(SUM(total_sales) , 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY sales_shift;

-- Order Size Analysis 
SELECT
    order_size,
    SUM(transaction_qty) AS Cups_Sold,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY order_size
ORDER BY Cups_Sold DESC;

-- Discount Eligible Orders
SELECT
discount_eligible,
COUNT(*) AS Orders,
   CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
   FROM coffee_shop_sales
GROUP BY discount_eligible;

-- Price Category 
SELECT
price_category,
COUNT(*) AS Orders,
CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY price_category;

-- Quantity Category Analysis
SELECT
quantity_category,
COUNT(*) AS Orders,
CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY quantity_category;

-- Maximum Sale
SELECT
MAX(total_sales) AS Highest_Sale
FROM coffee_shop_sales;

--     Minimum Sale
SELECT
MIN(total_sales) AS Lowest_Sale
FROM coffee_shop_sales;
-- Highest Revenues *****************************
-- Highest Revenue Store
SELECT
    store_location,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY store_location
ORDER BY SUM(total_sales) DESC
LIMIT 1;

-- Highest Selling Product Type 
SELECT
    product_type,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY product_type
ORDER BY SUM(total_sales) DESC
LIMIT 1;

-- Average Sale per Transaction
SELECT
    CONCAT('$', FORMAT(AVG(total_sales), 2)) AS Average_Sale_USD
FROM coffee_shop_sales;

-- Store and Product Revenue
SELECT
    store_location,
    product_type,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY
    store_location,
    product_type
ORDER BY SUM(total_sales) DESC;

-- Monthly Revenue by Store (highest )
SELECT
month_name,
store_location,
CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY
month_name,
store_location
ORDER BY month_name;

-- Peak Selling Time
SELECT
time_slot,
COUNT(transaction_id) AS Transactions,
CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY time_slot
ORDER BY Transactions DESC;

-- Sales by Date
SELECT
transaction_date,
CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY transaction_date
ORDER BY transaction_date;

-- Top 5 Revenue Days (USD)
SELECT
    transaction_date,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY transaction_date
ORDER BY SUM(total_sales) DESC
LIMIT 5;


-- Rank Products by Sales
SELECT
product_detail,
CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD,
RANK() OVER (ORDER BY SUM(total_sales) DESC) AS Product_Rank
FROM coffee_shop_sales
GROUP BY product_detail;

-- Running Total of Sales ( Daily Sales 
SELECT 
    transaction_date,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Daily_Sales_USD,
    CONCAT('$', FORMAT(
        SUM(SUM(total_sales)) OVER (ORDER BY transaction_date), 2
    )) AS Running_Total_USD
FROM coffee_shop_sales
GROUP BY transaction_date
ORDER BY transaction_date;


-- -- Top 3 Products in Each Store 
WITH RankedProducts AS (
    SELECT
        store_location,
        product_detail,
        CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD,
        ROW_NUMBER() OVER (
            PARTITION BY store_location
            ORDER BY SUM(total_sales) DESC
        ) AS rn
    FROM coffee_shop_sales
    GROUP BY store_location, product_detail
)
SELECT *
FROM RankedProducts
WHERE rn <= 3
ORDER BY store_location, rn;

-- Sales by Month
SELECT
    month_name,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Monthly_Sales_USD,
    CONCAT(
        '$',
        FORMAT(
            SUM(SUM(total_sales)) OVER (ORDER BY MIN(transaction_date)),
            2
        )
    ) AS Cumulative_Sales_USD
FROM coffee_shop_sales
GROUP BY month_name
ORDER BY MIN(transaction_date);

-- Store Contribution Percentage
SELECT
    store_location,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD,
    ROUND(
        SUM(total_sales) * 100.0 /
        (SELECT SUM(total_sales) FROM coffee_shop_sales),
        2
    ) AS Revenue_Percentage
FROM coffee_shop_sales
GROUP BY store_location
ORDER BY SUM(total_sales) DESC;

-- Find Duplicate Transactions
SELECT
    transaction_id,
    COUNT(*) AS Duplicate_Count
FROM coffee_shop_sales
GROUP BY transaction_id
HAVING COUNT(*) > 1;

-- Most Popular Time Slot
SELECT
    time_slot,
    COUNT(*) AS Orders
FROM coffee_shop_sales
GROUP BY time_slot
ORDER BY Orders DESC
LIMIT 1;

 -- Month-over-Month Sales Growth -----------------------------------------
WITH MonthlySales AS (
    SELECT
        month_name,
        MIN(transaction_date) AS Month_Date,
        SUM(total_sales) AS Revenue
    FROM coffee_shop_sales
    GROUP BY month_name
)
SELECT
    month_name,
    CONCAT('$', FORMAT(Revenue, 2)) AS Revenue_USD,
    CONCAT('$', FORMAT(LAG(Revenue) OVER (ORDER BY Month_Date), 2)) AS Previous_Month_USD,
    CONCAT('$', FORMAT(
        Revenue - LAG(Revenue) OVER (ORDER BY Month_Date), 2
    )) AS Growth_USD
FROM MonthlySales
ORDER BY Month_Date;

-- Highest Revenue Month
SELECT
    month_name,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY month_name
ORDER BY SUM(total_sales) DESC
LIMIT 1;

-- -- Top Product in Each Store (Rank )
WITH ProductSales AS (
    SELECT
        store_location,
        product_detail,
        CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD,
        RANK() OVER (
            PARTITION BY store_location
            ORDER BY SUM(total_sales) DESC
        ) AS rnk
    FROM coffee_shop_sales
    GROUP BY store_location, product_detail
)
SELECT *
FROM ProductSales
WHERE rnk = 1
ORDER BY store_location;

 -- Products Above Average Sales 
SELECT
    product_detail,
    CONCAT('$', FORMAT(SUM(total_sales), 2)) AS Revenue_USD
FROM coffee_shop_sales
GROUP BY product_detail
HAVING SUM(total_sales) >
(
    SELECT AVG(total_sales)
    FROM coffee_shop_sales
)
ORDER BY SUM(total_sales) DESC;