
-- Day 08: PayWave Chennai
-- Dataset ID: T01
-- BRD: BRD-B Type 1

CREATE DATABASE IF NOT EXISTS paywave;
USE paywave;

-- 1. Merchants table
CREATE TABLE merchants (
    merchant_id VARCHAR(6) PRIMARY KEY,
    merchant_name VARCHAR(80) NOT NULL,
    category VARCHAR(30) NOT NULL,
    city VARCHAR(40) NOT NULL,
    onboarded_on DATE NOT NULL,
    mdr_pct DECIMAL(4,2) NOT NULL
) ENGINE=InnoDB;

-- 2. Campaigns table
CREATE TABLE campaigns (
    campaign_id VARCHAR(6) PRIMARY KEY,
    campaign_name VARCHAR(60) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    cashback_pct DECIMAL(5,2) NOT NULL,
    max_cashback DECIMAL(10,2) NOT NULL,
    audience VARCHAR(20) NOT NULL,
    CONSTRAINT chk_campaign_dates
        CHECK (end_date >= start_date)
) ENGINE=InnoDB;

-- 3. Users table
CREATE TABLE users (
    user_id VARCHAR(8) PRIMARY KEY,
    full_name VARCHAR(80) NOT NULL,
    gender VARCHAR(10),
    date_of_birth DATE,
    city VARCHAR(40),
    signup_date DATE NOT NULL,
    kyc_level VARCHAR(10),
    device_os VARCHAR(10),
    referred_by VARCHAR(8),
    signup_campaign VARCHAR(6),

    CONSTRAINT fk_users_referrer
        FOREIGN KEY (referred_by)
        REFERENCES users(user_id),

    CONSTRAINT fk_users_campaign
        FOREIGN KEY (signup_campaign)
        REFERENCES campaigns(campaign_id)
) ENGINE=InnoDB;

-- 4. Transactions table
CREATE TABLE transactions (
    txn_id BIGINT PRIMARY KEY,
    user_id VARCHAR(8) NOT NULL,
    merchant_id VARCHAR(6),
    txn_type VARCHAR(10) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    txn_time DATETIME NOT NULL,
    status VARCHAR(10) NOT NULL,
    bank_partner VARCHAR(20),
    cashback DECIMAL(8,2) NOT NULL DEFAULT 0,
    campaign_id VARCHAR(6),

    CONSTRAINT fk_transactions_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_transactions_merchant
        FOREIGN KEY (merchant_id)
        REFERENCES merchants(merchant_id),

    CONSTRAINT fk_transactions_campaign
        FOREIGN KEY (campaign_id)
        REFERENCES campaigns(campaign_id),

    CONSTRAINT chk_transaction_amount
        CHECK (amount > 0),

    CONSTRAINT chk_cashback_nonnegative
        CHECK (cashback >= 0)
) ENGINE=InnoDB;

-- 5. Refunds table
CREATE TABLE refunds (
    refund_id VARCHAR(10) PRIMARY KEY,
    txn_id BIGINT NOT NULL,
    refund_amount DECIMAL(12,2) NOT NULL,
    refund_date DATE NOT NULL,
    reason VARCHAR(40),

    CONSTRAINT fk_refunds_transaction
        FOREIGN KEY (txn_id)
        REFERENCES transactions(txn_id)
) ENGINE=InnoDB;
