-- Compare debit and credit transactions across different channels --
use trustbank;
-- Compare debit and credit transactions across different channels --
SELECT
    channel,
    txn_type,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY channel, txn_type;
-- Display only account types having a total balance greater than ₹10 lakh --
SELECT
    account_type,
    SUM(current_balance) AS total_balance
FROM accounts
GROUP BY account_type 
HAVING SUM(current_balance) > 1000000;
-- Find active accounts and display only account types having more than 100 accounts --
SELECT
    account_type,
    COUNT(*) AS total_accounts
FROM accounts
WHERE status = 'Active'
GROUP BY account_type
HAVING COUNT(*) > 100;
-- Classify account balances into High, Medium and Low --
SELECT
    account_id,
    current_balance,
    CASE
        WHEN current_balance >= 100000 THEN 'High Balance'
        WHEN current_balance >= 50000 THEN 'Medium Balance'
        ELSE 'Low Balance'
    END AS balance_category
FROM accounts;
-- Calculate the total balance of all accounts -- -- using aggregations --
select SUM(current_balance) AS Total_balance from accounts;
-- Find the number of unique customers in accounts --
select count(distinct customer_id) AS 'unique customers' from customers;
-- Find the average transaction amount for each transaction type --
select txn_type,AVG(amount) AS 'Average transactions' from transactions group by txn_type;
-- Display only channels having more than 500 transactions --
select channel,count(*) AS' Total transactions' from transactions group by channel having count(*)>500;
-- Find the highest transaction amount for each channel. --
select channel,MAX(amount) AS 'highest_amount' from transactions group by channel;
-- Find account types with an average balance greater than ₹75,000 --
select account_type,AVG(current_balance) AS'Average balance'from accounts  group by account_type having  AVG(current_balance)>75000;
-- Calculate total debit and credit amounts separately --
select txn_type,SUM(amount) AS Total_Amount from transactions group by txn_type;
-- Find the top five channels based on transaction value --
select channel,sum(amount) AS 'Total_transaction_value' from transactions group by channel order by Total_transaction_value DESC LIMIT 5;



