
USE paywave;

-- Q1: WHERE with equality
-- Display failed transactions
SELECT *
FROM transactions
WHERE status = 'Failed';

-- Q2: WHERE with BETWEEN
-- Find transactions between Rs.100 and Rs.1000
SELECT txn_id, amount, status
FROM transactions
WHERE amount BETWEEN 100 AND 1000;

-- Q3: WHERE with IN
-- Find P2M and P2P transactions
SELECT txn_id, txn_type, amount
FROM transactions
WHERE txn_type IN ('P2M', 'P2P');

-- Q4: WHERE with LIKE and IS NULL
-- Find bank partners matching the pattern or missing merchant IDs
SELECT txn_id, bank_partner, merchant_id
FROM transactions
WHERE bank_partner LIKE '%Bank'
   OR merchant_id IS NULL;

-- Q5: ORDER BY and LIMIT
-- Find the 10 largest transactions
SELECT txn_id, amount, txn_type
FROM transactions
ORDER BY amount DESC
LIMIT 10;

-- Q6: ORDER BY and LIMIT
-- Find the 10 most recent refunds
SELECT refund_id, refund_amount, refund_date
FROM refunds
ORDER BY refund_date DESC
LIMIT 10;

-- Q7: DISTINCT
-- List unique merchant categories
SELECT DISTINCT category
FROM merchants;

-- Q8: DISTINCT
-- List unique bank partners
SELECT DISTINCT bank_partner
FROM transactions;

-- Q9: CASE WHEN
-- Classify transactions by ticket size
SELECT
    txn_id,
    amount,
    CASE
        WHEN amount < 500 THEN 'Small'
        WHEN amount <= 2000 THEN 'Medium'
        ELSE 'Large'
    END AS ticket_size
FROM transactions;

-- Q10: Date function
-- Monthly transaction summary
SELECT
    DATE_FORMAT(txn_time, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_amount
FROM transactions
GROUP BY DATE_FORMAT(txn_time, '%Y-%m')
ORDER BY transaction_month;
