-- ==========================================
-- 1. OVERALL BUSINESS PERFORMANCE
-- ==========================================
SELECT 
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore;


-- ==========================================
-- 2. CATEGORY LEVEL ANALYSIS
-- ==========================================
SELECT 
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY category
ORDER BY total_profit DESC;


-- ==========================================
-- 3. SUB-CATEGORY PERFORMANCE
-- ==========================================
SELECT 
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit DESC;


-- ==========================================
-- 4. TOP 10 PROFITABLE PRODUCTS
-- ==========================================
SELECT 
    product_name,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;


-- ==========================================
-- 5. TOP 10 LOSS-MAKING PRODUCTS
-- ==========================================
SELECT 
    product_name,
    ROUND(SUM(profit), 2) AS total_loss
FROM superstore
GROUP BY product_name
ORDER BY total_loss ASC
LIMIT 10;


-- ==========================================
-- 6. REGION-WISE PERFORMANCE
-- ==========================================
SELECT 
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;


-- ==========================================
-- 7. STATE-WISE PROFIT (TOP & BOTTOM)
-- ==========================================
SELECT 
    state,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY state
ORDER BY total_profit DESC;


-- ==========================================
-- 8. CUSTOMER SEGMENT ANALYSIS
-- ==========================================
SELECT 
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY segment
ORDER BY total_profit DESC;


-- ==========================================
-- 9. DISCOUNT IMPACT ON PROFIT
-- ==========================================
SELECT 
    discount,
    ROUND(AVG(profit), 2) AS avg_profit
FROM superstore
GROUP BY discount
ORDER BY discount;



-- ==========================================
-- 10. TOP 10 CUSTOMERS BY SALES
-- ==========================================
SELECT 
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;


-- ==========================================
-- 11. SHIPPING MODE ANALYSIS
-- ==========================================
SELECT 
    ship_mode,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY ship_mode
ORDER BY total_profit DESC;