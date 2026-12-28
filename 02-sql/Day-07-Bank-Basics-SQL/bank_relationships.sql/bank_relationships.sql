SELECT
    c.customer_id,
    c.customer_name,
    COUNT(a.account_id) AS total_accounts
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
GROUP BY
    c.customer_id,
    c.customer_name;