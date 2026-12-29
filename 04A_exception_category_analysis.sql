-- EXCEPTION CATEGORY ANALYSIS

WITH reconciliation AS (
    SELECT
        i.trade_id,
        CASE
            WHEN c.trade_id IS NULL
                THEN 'Missing Counterparty Trade'
            WHEN i.amount <> c.amount
                THEN 'Amount Discrepancy'
            WHEN i.settlement_date <> c.settlement_date
                THEN 'Settlement Date Discrepancy'
            WHEN c.status <> 'CONFIRMED'
                THEN 'Status Exception'
            ELSE 'Matched'
        END AS reconciliation_status
    FROM internal_trades i
    LEFT JOIN counterparty_trades c
        ON i.trade_id = c.trade_id
)

SELECT
    reconciliation_status,
    COUNT(*) AS total_trades
FROM reconciliation
WHERE reconciliation_status <> 'Matched'
GROUP BY reconciliation_status
ORDER BY total_trades DESC;