-- Check Total Transactions-- 

SELECT COUNT(*) AS total_transactions
FROM upi_transactions;

-- Check Fraud vs Legit Transactions
SELECT 
    fraud_flag,
    COUNT(*) AS transaction_count
FROM upi_transactions
GROUP BY fraud_flag;

-- Overall Fraud Rate
SELECT 
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100 / COUNT(*), 2) AS fraud_rate_percent
FROM upi_transactions;

-- Fraud by Transaction Type

SELECT 
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY transaction_type
ORDER BY fraud_rate DESC;

-- Fraud by Device Type-- 

SELECT 
    device_type,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY device_type
ORDER BY fraud_rate DESC;
