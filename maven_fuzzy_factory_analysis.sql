USE maven_fuzzy_factory;
GO

-- 1. Verify row counts across all 6 tables
SELECT 'website_sessions' AS table_name, COUNT(*) AS row_count FROM website_sessions
UNION ALL SELECT 'website_pageviews', COUNT(*) FROM website_pageviews
UNION ALL SELECT 'orders_mav', COUNT(*) FROM orders_mav
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_item_refunds', COUNT(*) FROM order_item_refunds
UNION ALL SELECT 'products', COUNT(*) FROM products;

-- 2. Standardize NULL / blank marketing fields in website_sessions
UPDATE website_sessions
SET 
    utm_source = COALESCE(NULLIF(LTRIM(RTRIM(utm_source)), ''), 'Direct / Organic'),
    utm_campaign = COALESCE(NULLIF(LTRIM(RTRIM(utm_campaign)), ''), 'Direct / Organic'),
    utm_content = COALESCE(NULLIF(LTRIM(RTRIM(utm_content)), ''), 'None'),
    http_referer = COALESCE(NULLIF(LTRIM(RTRIM(http_referer)), ''), 'Direct')
WHERE utm_source IS NULL OR LTRIM(RTRIM(utm_source)) = ''
   OR utm_campaign IS NULL OR LTRIM(RTRIM(utm_campaign)) = ''
   OR utm_content IS NULL OR LTRIM(RTRIM(utm_content)) = ''
   OR http_referer IS NULL OR LTRIM(RTRIM(http_referer)) = '';
GO
-- ==========================================================
-- SESSION 3: BUSINESS ANALYSIS QUERIES (QUESTIONS 1 - 5)
-- ==========================================================

-- 1. Total number of unique orders
SELECT COUNT(DISTINCT order_id) AS total_unique_orders
FROM orders_mav;

-- 2. Total revenue generated
SELECT ROUND(SUM(price_usd), 2) AS total_revenue
FROM orders_mav;

-- 3. Five products generating the highest revenue
SELECT TOP 5
    p.product_name,
    ROUND(SUM(oi.price_usd), 2) AS product_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY product_revenue DESC;

-- 4. Best performing product categories/types (Primary vs Cross-Sell items)
SELECT 
    CASE WHEN oi.is_primary_item = 1 THEN 'Primary Product' ELSE 'Cross-Sell Item' END AS product_type,
    COUNT(oi.order_item_id) AS units_sold,
    ROUND(SUM(oi.price_usd), 2) AS total_revenue
FROM order_items oi
GROUP BY CASE WHEN oi.is_primary_item = 1 THEN 'Primary Product' ELSE 'Cross-Sell Item' END
ORDER BY total_revenue DESC;

-- 5. Marketing sources generating the most website sessions
SELECT 
    utm_source AS marketing_source,
    COUNT(DISTINCT website_session_id) AS total_sessions
FROM website_sessions
GROUP BY utm_source
ORDER BY total_sessions DESC;
-- ==========================================================
-- SESSION 4: FIX LITERAL 'NULL' VALUES + QUERIES (6 - 10)
-- ==========================================================

-- Clean up literal 'NULL' text or blank values in website_sessions
UPDATE website_sessions
SET 
    utm_source = 'Direct / Organic',
    utm_campaign = CASE WHEN utm_campaign IS NULL OR utm_campaign IN ('', 'NULL') THEN 'Direct / Organic' ELSE utm_campaign END,
    utm_content = CASE WHEN utm_content IS NULL OR utm_content IN ('', 'NULL') THEN 'None' ELSE utm_content END,
    http_referer = CASE WHEN http_referer IS NULL OR http_referer IN ('', 'NULL') THEN 'Direct' ELSE http_referer END
WHERE utm_source IS NULL OR utm_source IN ('', 'NULL');
GO

-- Re-verify Question 5 (Marketing sources after cleaning 'NULL')
SELECT 
    utm_source AS marketing_source,
    COUNT(DISTINCT website_session_id) AS total_sessions
FROM website_sessions
GROUP BY utm_source
ORDER BY total_sessions DESC;

-- 6. Device type generating the most website traffic
SELECT 
    device_type,
    COUNT(DISTINCT website_session_id) AS total_sessions
FROM website_sessions
GROUP BY device_type
ORDER BY total_sessions DESC;

-- 7. Website session-to-order conversion rate (%)
SELECT 
    COUNT(DISTINCT ws.website_session_id) AS total_sessions,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(COUNT(DISTINCT o.order_id) * 100.0 / COUNT(DISTINCT ws.website_session_id), 2) AS conversion_rate_pct
FROM website_sessions ws
LEFT JOIN orders_mav o ON ws.website_session_id = o.website_session_id;

-- 8. Total number and value of refunds
SELECT 
    COUNT(DISTINCT order_item_refund_id) AS total_refunds,
    ROUND(SUM(refund_amount_usd), 2) AS total_refund_value
FROM order_item_refunds;

-- 9. Months recording highest and lowest revenue (ranked highest to lowest)
SELECT 
    YEAR(created_at) AS sales_year,
    MONTH(created_at) AS sales_month,
    ROUND(SUM(price_usd), 2) AS monthly_revenue
FROM orders_mav
GROUP BY YEAR(created_at), MONTH(created_at)
ORDER BY monthly_revenue DESC;

-- 10. Average Order Value (AOV)
SELECT 
    ROUND(SUM(price_usd) / COUNT(DISTINCT order_id), 2) AS average_order_value
FROM orders_mav;
