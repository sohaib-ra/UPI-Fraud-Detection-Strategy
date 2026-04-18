-- Fraud by Sender Age Group

SELECT 
    sender_age_group,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100.0 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY sender_age_group
ORDER BY fraud_rate DESC;

-- Fraud by Receiver Age Group

SELECT 
    receiver_age_group,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100.0 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY receiver_age_group
ORDER BY fraud_rate DESC;

-- Fraud by Sender Bank

SELECT 
    sender_bank,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100.0 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY sender_bank
ORDER BY fraud_rate DESC;

-- Fraud by Receiver Bank

SELECT 
    receiver_bank,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100.0 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY receiver_bank
ORDER BY fraud_rate DESC;

-- High Value Fraud Transactions

SELECT 
    transaction_id,
    sender_bank,
    receiver_bank,
    amount_inr,
    device_type,
    network_type,
    sender_state
FROM upi_transactions
WHERE fraud_flag = 1
ORDER BY amount_inr DESC
LIMIT 10;

-- Fraud by Transaction Amount Range

SELECT 
    CASE
        WHEN amount_inr < 500 THEN 'Low Value'
        WHEN amount_inr BETWEEN 500 AND 2000 THEN 'Medium Value'
        ELSE 'High Value'
    END AS amount_category,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(SUM(fraud_flag) * 100.0 / COUNT(*), 2) AS fraud_rate
FROM upi_transactions
GROUP BY amount_category
ORDER BY fraud_rate DESC;