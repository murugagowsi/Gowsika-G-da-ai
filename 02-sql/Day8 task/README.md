# Day 08 – PayWave SQL (Coimbatore, Dataset T26)

## Source files
- BRD: `BRD-B_Type2_PayWave_Coimbatore`
- Dataset: `PayWave_T26_data.sql`
- BRD document ID: `PW2-BRD-2026-01`
- Database: MySQL 8, `paywave`

## Deliverables
- `paywave_schema.sql` – database and five table definitions (BR-01)
- `core_queries.sql` – ten commented starter queries

## Table row counts
The source SQL file declares the following insert totals. Run the count queries below after a successful import and record the actual results.

| Table | Expected rows |
|---|---:|
| merchants | 113 |
| campaigns | 5 |
| users | 1,339 |
| transactions | 14,137 |
| refunds | 235 |

```sql
USE paywave;
SELECT COUNT(*) AS merchant_rows FROM merchants;
SELECT COUNT(*) AS campaign_rows FROM campaigns;
SELECT COUNT(*) AS user_rows FROM users;
SELECT COUNT(*) AS transaction_rows FROM transactions;
SELECT COUNT(*) AS refund_rows FROM refunds;
```

Actual verified counts:
- merchants: [fill after running]
- campaigns: [fill after running]
- users: [fill after running]
- transactions: [fill after running]
- refunds: [fill after running]

## Design decisions
1. `merchant_id`, `campaign_id`, `user_id`, `txn_id`, and `refund_id` are primary keys because each identifies one record in its table. Foreign keys connect users to referrers/campaigns, transactions to users/merchants/campaigns, and refunds to transactions.
2. `transactions.merchant_id`, `transactions.campaign_id`, `users.referred_by`, and `users.signup_campaign` allow NULL because the BRD describes these relationships as optional (for example, non-P2M transactions and organic sign-ups). `cashback` has DEFAULT 0.

## CHECK constraints
- Merchant MDR percentage is between 0 and 100.
- Campaign dates must have `end_date >= start_date`; campaign cashback values cannot be negative.
- Transaction amount must be greater than 0 and cashback cannot be negative.
- Refund amount cannot be negative.

The schema intentionally does not enforce the business rule that failed/pending transactions must have zero cashback or that refunds must be no greater than the original successful payment. The BRD reports these as known data-quality observations; enforcing them as CHECK constraints would reject records that need to be loaded and audited.

## Index recommendations (SQL / DB Dev track tip)
Consider indexes on `transactions(txn_time)`, `transactions(status)`, `transactions(bank_partner, txn_time)`, `transactions(merchant_id)`, and `refunds(txn_id)`. These support date filtering, status/bank reliability analysis, merchant joins, and refund joins. Confirm with `EXPLAIN` before claiming a performance improvement.

## Daily log entry
- Day 08: Prepared PayWave T26 schema from the Coimbatore Type 2 BRD, planned data load, row-count verification, and ten core queries. Update this entry after successfully running the schema and loading the data.
