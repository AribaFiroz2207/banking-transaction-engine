USE banking_db;

INSERT INTO customer (customer_id, full_name, email, phone) VALUES
('CUST001', 'Anjali Yadav', 'anjali.yadav@example.com', '9876543210'),
('CUST002', 'Armaan Soni',  'armaan.soni@example.com',  '9876543211'),
('CUST003', 'Arun Trivedi', 'arun.trivedi@example.com', '9876543212');

INSERT INTO account (account_id, customer_id, balance, status) VALUES
('ACC1001', 'CUST001', 10000.00, 'ACTIVE'),
('ACC1002', 'CUST002', 50000.00, 'ACTIVE'),
('ACC1003', 'CUST003', 25000.00, 'INACTIVE'),
('ACC1004', 'CUST001', 15000.00, 'ACTIVE');