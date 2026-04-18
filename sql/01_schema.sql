create database upi_fraud_analysis;
USE upi_fraud_analysis;


CREATE TABLE upi_transactions (
    transaction_id VARCHAR(50),
    timestamp VARCHAR(50),
    transaction_type VARCHAR(50),
    merchant_category VARCHAR(100),
    amount_inr FLOAT,
    transaction_status VARCHAR(20),
    sender_age_group VARCHAR(20),
    receiver_age_group VARCHAR(20),
    sender_state VARCHAR(50),
    sender_bank VARCHAR(50),
    receiver_bank VARCHAR(50),
    device_type VARCHAR(20),
    network_type VARCHAR(20),
    fraud_flag INT,
    hour_of_day INT,
    day_of_week VARCHAR(20),
    is_weekend INT
);


LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/upi_transactions_processed.csv'
INTO TABLE upi_transactions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * FROM upi_transactions LIMIT 5;