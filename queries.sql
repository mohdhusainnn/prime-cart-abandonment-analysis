-- Amazon Prime Cart Abandonment: SQL queries (run on table cart_sessions)
-- Results reconcile with the Excel pivots (985 sessions, 336 abandoned of 668 cart sessions)

-- Query 1: Overall conversion rate
SELECT
    COUNT(*) AS total_sessions,
    SUM(CASE WHEN Drop_off_Stage = 'Success' THEN 1 ELSE 0 END) AS purchases,
    ROUND(100.0 * SUM(CASE WHEN Drop_off_Stage = 'Success' THEN 1 ELSE 0 END) / COUNT(*), 1) AS conversion_pct
FROM cart_sessions;

-- Query 2: Sessions ending at each stage
SELECT Drop_off_Stage, COUNT(*) AS sessions
FROM cart_sessions
GROUP BY Drop_off_Stage
ORDER BY sessions DESC;

-- Query 3: Cart abandonment rate by Prime status
SELECT
    Prime_Member_Status,
    COUNT(*) AS cart_sessions,
    SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) AS abandoned,
    ROUND(100.0 * SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) / COUNT(*), 1) AS abandonment_pct
FROM cart_sessions
WHERE Items_in_Cart > 0
GROUP BY Prime_Member_Status;

-- Query 4: Revenue at risk by traffic source
-- NOTE: The PRD version filtered only on Total_Cart_Value BETWEEN 0.01 AND 1000.
-- That kept one session with 80 items worth $28.77 (Organic Search), which the Excel
-- pivot excludes via Value_Flag. Using Value_Flag and Value_Missing makes SQL match Excel.
-- Excluded rows: outliers (negative value, value over $1,000, or over 20 items)
-- and carts with a missing value.
SELECT
    Traffic_Source,
    COUNT(*) AS abandoned_carts,
    ROUND(SUM(Total_Cart_Value), 2) AS revenue_at_risk,
    ROUND(AVG(Total_Cart_Value), 2) AS avg_abandoned_cart
FROM cart_sessions
WHERE Items_in_Cart > 0
  AND Drop_off_Stage <> 'Success'
  AND Value_Flag = 'OK'
  AND Value_Missing = 0
GROUP BY Traffic_Source
ORDER BY revenue_at_risk DESC;


-- Query 5: Customer segments
-- Same rules as the Excel Segment column, including the "Value Unreliable" group
SELECT
    CASE
        WHEN Items_in_Cart = 0 THEN 'Browsers'
        WHEN Drop_off_Stage = 'Success' THEN 'Purchasers'
        WHEN Value_Flag = 'Outlier' OR Value_Missing = 1 THEN 'Abandoned - Value Unreliable'
        WHEN Total_Cart_Value < 50 THEN 'Low-Value Abandoners'
        WHEN Total_Cart_Value < 150 THEN 'Mid-Value Abandoners'
        ELSE 'High-Value Abandoners'
    END AS segment,
    COUNT(*) AS sessions,
    ROUND(SUM(Total_Cart_Value), 2) AS total_value
FROM cart_sessions
GROUP BY segment
ORDER BY sessions DESC;