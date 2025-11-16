-- data.sql
USE banking_db;

-- Customers
INSERT INTO customers (first_name, last_name, email, phone, city) VALUES
('Aman', 'Kumar', 'aman.k@example.com', '9876543210', 'Bhubaneswar'),
('Sheetal', 'Roy', 'sheetal.r@example.com', '9876501234', 'Delhi'),
('Ravi', 'Sharma', 'ravi.s@example.com', '9123456780', 'Mumbai');

-- Accounts
INSERT INTO accounts (customer_id, account_type, balance) VALUES
(1, 'SAVINGS', 5000.00),
(1, 'CURRENT', 15000.00),
(2, 'SAVINGS', 12000.50),
(3, 'SAVINGS', 300.75);

-- Transactions
INSERT INTO transactions (account_id, txn_type, amount, remarks) VALUES
(1, 'DEPOSIT', 2000.00, 'Salary'),
(1, 'WITHDRAWAL', 500.00, 'ATM withdrawal'),
(2, 'DEPOSIT', 5000.00, 'Project payout'),
(3, 'DEPOSIT', 12000.50, 'Initial deposit'),
(4, 'DEPOSIT', 300.75, 'Joining Bonus');
