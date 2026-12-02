CREATE DATABASE IF NOT EXISTS banking_db;
USE banking_db;

--1) Customer table
CREATE TABLE customer (
    customer_id VARCHAR(20) PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) UNIQUE NOT NULL,
    phone       VARCHAR(15) NOT NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2) Account table
CREATE TABLE account (
    account_id  VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    balance     DECIMAL(15, 2) NOT NULL CHECK (balance >= 0),
    status      ENUM('ACTIVE', 'INACTIVE', 'FROZEN') NOT NULL DEFAULT 'ACTIVE',
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_account_customer FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
) ENGINE=InnoDB;

-- 3) Transactions table
CREATE TABLE transactions (
    id                  BIGINT AUTO_INCREMENT PRIMARY KEY,
    transaction_id      VARCHAR(50) UNIQUE NOT NULL,
    source_account      VARCHAR(20) NULL,
    destination_account VARCHAR(20) NULL,
    amount              DECIMAL(15, 2) NOT NULL CHECK (amount > 0),
    type                ENUM('DEPOSIT', 'WITHDRAWAL', 'TRANSFER') NOT NULL,
    status              ENUM('SUCCESS', 'FAILED', 'REJECTED') NOT NULL,
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_txn_source FOREIGN KEY (source_account) REFERENCES account(account_id),
    CONSTRAINT fk_txn_dest   FOREIGN KEY (destination_account) REFERENCES account(account_id)
) ENGINE=InnoDB;

-- 4) Transaction audit trail
CREATE TABLE transaction_audit (
    audit_id       BIGINT AUTO_INCREMENT PRIMARY KEY,
    transaction_id VARCHAR(50) NOT NULL,
    thread_name    VARCHAR(50) NOT NULL,
    operation      VARCHAR(20) NOT NULL,
    duration_ms    BIGINT NOT NULL,
    logged_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_audit_txn FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id)
) ENGINE=InnoDB;

-- 5) Failed transactions for investigation
CREATE TABLE failed_transaction (
    failure_id     BIGINT AUTO_INCREMENT PRIMARY KEY,
    transaction_id VARCHAR(50) NOT NULL,
    error_category VARCHAR(50) NOT NULL,
    reason         VARCHAR(255) NOT NULL,
    failed_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_failed_txn FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id)
) ENGINE=InnoDB;