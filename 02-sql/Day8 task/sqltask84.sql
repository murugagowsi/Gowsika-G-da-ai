USE paywave;

SELECT 'users' AS table_name, COUNT(*) AS total_rows
FROM users

UNION ALL

SELECT 'merchants', COUNT(*)
FROM merchants

UNION ALL

SELECT 'campaigns', COUNT(*)
FROM campaigns

UNION ALL

SELECT 'transactions', COUNT(*)
FROM transactions

UNION ALL

SELECT 'refunds', COUNT(*)
FROM refunds;
USE paywave;

SELECT *
FROM transactions
LIMIT 10;
SELECT *
FROM refunds
LIMIT 10;
SELECT
    MIN(txn_time) AS first_transaction,
    MAX(txn_time) AS last_transaction,
    COUNT(*) AS total_transactions
FROM transactions;