-- Banking Transaction Analysis: SQL extension
-- Example syntax: PostgreSQL
-- Load transactions.csv as transactions and branch_master.csv as branch_master.

-- 1. Overall transaction KPIs
SELECT
    COUNT(*) AS transaction_count,
    ROUND(SUM(transaction_amount_inr)::numeric, 2) AS total_transaction_value,
    ROUND(AVG(transaction_amount_inr)::numeric, 2) AS average_transaction_value
FROM transactions;

-- 2. Transaction status distribution
SELECT
    status,
    COUNT(*) AS transaction_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS transaction_share_pct,
    ROUND(SUM(transaction_amount_inr)::numeric, 2) AS recorded_amount
FROM transactions
GROUP BY status
ORDER BY transaction_count DESC;

-- 3. Successful value (do not confuse attempted value with successful value)
SELECT
    ROUND(SUM(CASE WHEN status = 'Successful'
                   THEN transaction_amount_inr ELSE 0 END)::numeric, 2)
        AS successful_transaction_value
FROM transactions;

-- 4. Monthly transaction trend
SELECT
    DATE_TRUNC('month', transaction_date)::date AS reporting_month,
    COUNT(*) AS transaction_count,
    ROUND(SUM(transaction_amount_inr)::numeric, 2) AS total_value,
    ROUND(SUM(CASE WHEN status = 'Successful'
                   THEN transaction_amount_inr ELSE 0 END)::numeric, 2)
        AS successful_value
FROM transactions
GROUP BY 1
ORDER BY 1;

-- 5. Channel performance
SELECT
    channel,
    COUNT(*) AS transaction_count,
    ROUND(SUM(transaction_amount_inr)::numeric, 2) AS total_value
FROM transactions
GROUP BY channel
ORDER BY total_value DESC;

-- 6. Transaction type analysis
SELECT
    transaction_type,
    COUNT(*) AS transaction_count,
    ROUND(SUM(transaction_amount_inr)::numeric, 2) AS total_value
FROM transactions
GROUP BY transaction_type
ORDER BY total_value DESC;

-- 7. Branch and regional performance
SELECT
    b.branch_name,
    b.region,
    COUNT(*) AS transaction_count,
    ROUND(SUM(t.transaction_amount_inr)::numeric, 2) AS total_value,
    ROUND(SUM(CASE WHEN t.status = 'Successful'
                   THEN t.transaction_amount_inr ELSE 0 END)::numeric, 2)
        AS successful_value
FROM transactions t
JOIN branch_master b
    ON t.branch_id = b.branch_id
GROUP BY b.branch_name, b.region
ORDER BY total_value DESC;

-- 8. Data-quality checks: missing values and duplicate transaction IDs
SELECT
    COUNT(*) AS row_count,
    COUNT(DISTINCT transaction_id) AS distinct_transaction_ids,
    COUNT(*) - COUNT(DISTINCT transaction_id) AS duplicate_transaction_ids
FROM transactions;

-- 9. Check branch IDs without a matching branch master record
SELECT t.branch_id, COUNT(*) AS affected_rows
FROM transactions t
LEFT JOIN branch_master b
    ON t.branch_id = b.branch_id
WHERE b.branch_id IS NULL
GROUP BY t.branch_id;
