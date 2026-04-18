-- Fraud by Hour of Day

SELECT 
    hour_of_day,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100.0 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY hour_of_day
ORDER BY fraud_rate DESC;

-- Fraud by Weekend vs Weekday

SELECT 
    is_weekend,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100.0 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY is_weekend;

-- Fraud by Network Type

SELECT 
    network_type,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100.0 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY network_type
ORDER BY fraud_rate DESC;

-- Fraud by Merchant Category

SELECT 
    merchant_category,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100.0 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY merchant_category
ORDER BY fraud_rate DESC;

-- Fraud by Sender State

SELECT 
    sender_state,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100.0 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY sender_state
ORDER BY fraud_rate DESC;

-- Top 10 High-Risk States

SELECT 
    sender_state,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100.0 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY sender_state
ORDER BY fraud_rate DESC
LIMIT 10;