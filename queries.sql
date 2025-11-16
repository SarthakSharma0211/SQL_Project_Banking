-- queries.sql
-- 1) Basic SELECT: get all customers
SELECT * FROM customers;

-- 2) Join: list accounts with customer names
SELECT a.account_id, a.account_type, a.balance, c.first_name, c.last_name, c.email
FROM accounts a
JOIN customers c ON a.customer_id = c.customer_id;

-- 3) Aggregation: total balance per customer
SELECT c.customer_id, c.first_name, c.last_name, SUM(a.balance) AS total_balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- 4) Transactions for an account (most recent 5)
SELECT t.* FROM transactions t
WHERE t.account_id = 1
ORDER BY t.txn_date DESC
LIMIT 5;

-- 5) Insert (create new account for customer 3)
INSERT INTO accounts (customer_id, account_type, balance) VALUES (3, 'CURRENT', 5000.00);

-- 6) Update (credit interest to all savings accounts: add 1%)
UPDATE accounts
SET balance = ROUND(balance * 1.01, 2)
WHERE account_type = 'SAVINGS';

-- 7) Delete (remove tiny dormant accounts)
DELETE FROM accounts WHERE balance < 1.00;

-- 8) Window function example: running balance per account (MySQL 8+)
SELECT
  t.account_id,
  t.transaction_id,
  t.txn_date,
  t.txn_type,
  t.amount,
  SUM(CASE WHEN t.txn_type='DEPOSIT' THEN t.amount ELSE -t.amount END) 
    OVER (PARTITION BY t.account_id ORDER BY t.txn_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_balance
FROM transactions t
ORDER BY t.account_id, t.txn_date;

-- 9) Transfer simulation (withdraw from one account and deposit into another) - use transaction in application/back-end:
-- START TRANSACTION;
-- UPDATE accounts SET balance = balance - 1000 WHERE account_id = 1;
-- UPDATE accounts SET balance = balance + 1000 WHERE account_id = 2;
-- INSERT INTO transactions (account_id, txn_type, amount, remarks) VALUES (1,'WITHDRAWAL',1000,'Transfer to acc 2');
-- INSERT INTO transactions (account_id, txn_type, amount, remarks) VALUES (2,'DEPOSIT',1000,'Transfer from acc 1');
-- COMMIT;
