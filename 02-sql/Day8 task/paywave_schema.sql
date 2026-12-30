-- Day 08 | PayWave Coimbatore | Dataset T26
-- BR-01: Create database and tables from BRD PW2-BRD-2026-01
CREATE DATABASE IF NOT EXISTS paywave;
USE paywave;

-- Parent table 1
CREATE TABLE merchants (
    merchant_id   VARCHAR(6)  NOT NULL,
    merchant_name VARCHAR(80),
    category      VARCHAR(30),
    city          VARCHAR(40),
    onboarded_on  DATE,
    mdr_pct       DECIMAL(4,2),
    CONSTRAINT pk_merchants PRIMARY KEY (merchant_id),
    CONSTRAINT chk_merchants_mdr CHECK (mdr_pct BETWEEN 0 AND 100)
);

-- Parent table 2
CREATE TABLE campaigns (
    campaign_id   VARCHAR(6)  NOT NULL,
    campaign_name VARCHAR(60),
    start_date    DATE,
    end_date      DATE,
    cashback_pct  DECIMAL(6,2),
    max_cashback  DECIMAL(8,2),
    audience      VARCHAR(20),
    CONSTRAINT pk_campaigns PRIMARY KEY (campaign_id),
    CONSTRAINT chk_campaign_dates CHECK (end_date >= start_date),
    CONSTRAINT chk_campaign_cashback CHECK (cashback_pct >= 0 AND max_cashback >= 0)
);

-- Parent table 3 (self-referencing FK for referred_by)
CREATE TABLE users (
    user_id         VARCHAR(8)  NOT NULL,
    full_name       VARCHAR(80),
    gender          VARCHAR(10),
    date_of_birth   DATE,
    city            VARCHAR(40) NULL,
    signup_date     DATE,
    kyc_level       VARCHAR(10),
    device_os       VARCHAR(10),
    referred_by     VARCHAR(8) NULL,
    signup_campaign VARCHAR(6) NULL,
    CONSTRAINT pk_users PRIMARY KEY (user_id),
    CONSTRAINT fk_users_referrer FOREIGN KEY (referred_by) REFERENCES users(user_id),
    CONSTRAINT fk_users_campaign FOREIGN KEY (signup_campaign) REFERENCES campaigns(campaign_id)
);

-- Child table 1
CREATE TABLE transactions (
    txn_id       BIGINT       NOT NULL,
    user_id      VARCHAR(8)   NOT NULL,
    merchant_id  VARCHAR(6)   NULL,
    txn_type     VARCHAR(10),
    amount       DECIMAL(12,2),
    txn_time     DATETIME,
    status       VARCHAR(10),
    bank_partner VARCHAR(20),
    cashback     DECIMAL(8,2) DEFAULT 0,
    campaign_id  VARCHAR(6)   NULL,
    CONSTRAINT pk_transactions PRIMARY KEY (txn_id),
    CONSTRAINT fk_transactions_user FOREIGN KEY (user_id) REFERENCES users(user_id),
    CONSTRAINT fk_transactions_merchant FOREIGN KEY (merchant_id) REFERENCES merchants(merchant_id),
    CONSTRAINT fk_transactions_campaign FOREIGN KEY (campaign_id) REFERENCES campaigns(campaign_id),
    CONSTRAINT chk_transactions_amount CHECK (amount > 0),
    CONSTRAINT chk_transactions_cashback CHECK (cashback >= 0)
);

-- Child table 2
CREATE TABLE refunds (
    refund_id     VARCHAR(10) NOT NULL,
    txn_id        BIGINT      NOT NULL,
    refund_amount DECIMAL(12,2),
    refund_date   DATE,
    reason        VARCHAR(40),
    CONSTRAINT pk_refunds PRIMARY KEY (refund_id),
    CONSTRAINT fk_refunds_transaction FOREIGN KEY (txn_id) REFERENCES transactions(txn_id),
    CONSTRAINT chk_refunds_amount CHECK (refund_amount >= 0)
);
