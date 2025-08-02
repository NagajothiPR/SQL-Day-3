CREATE DATABASE bank_db;
USE bank_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(50),
    balance DECIMAL(12,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    amount DECIMAL(10,2),
    type VARCHAR(10), -- 'deposit' or 'withdrawal'
    date DATE,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);
SELECT 
    account_id,
    SUM(CASE WHEN type = 'deposit' THEN amount ELSE 0 END) AS total_deposits,
    SUM(CASE WHEN type = 'withdrawal' THEN amount ELSE 0 END) AS total_withdrawals
FROM transactions
GROUP BY account_id;
SELECT 
    MAX(amount) AS highest_transaction,
    MIN(amount) AS lowest_transaction
FROM transactions;
SELECT 
    account_id,
    SUM(amount) AS total_withdrawals
FROM transactions
WHERE type = 'withdrawal'
GROUP BY account_id
HAVING SUM(amount) > 10000;
SELECT 
    c.customer_id,
    c.name,
    a.account_id,
    a.account_type,
    a.balance
FROM customers c
INNER JOIN accounts a ON c.customer_id = a.customer_id;
SELECT 
    a.account_id,
    a.account_type,
    t.transaction_id
FROM accounts a
LEFT JOIN transactions t ON a.account_id = t.account_id
WHERE t.transaction_id IS NULL;
SELECT 
    c1.customer_id AS customer1_id,
    c1.name AS customer1_name,
    c2.customer_id AS customer2_id,
    c2.name AS customer2_name,
    c1.city
FROM customers c1
JOIN customers c2 
    ON c1.city = c2.city 
    AND c1.customer_id < c2.customer_id;
