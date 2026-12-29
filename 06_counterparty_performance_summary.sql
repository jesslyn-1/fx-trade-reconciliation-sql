-- COUNTERPARTY RECONCILIATION PERFORMANCE

WITH reconciliation AS (
    SELECT
        i.trade_id,
        i.counterparty,
        CASE
            WHEN c.trade_id IS NULL THEN 0
            WHEN i.amount <> c.amount THEN 0
            WHEN i.settlement_date <> c.settlement_date THEN 0
            WHEN c.status <> 'CONFIRMED' THEN 0
            ELSE 1
        END AS matched_flag
    FROM internal_trades i
    LEFT JOIN counterparty_trades c
        ON i.trade_id = c.trade_id
)

SELECT
    counterparty,
    COUNT(*) AS total_trades,
    SUM(matched_flag) AS matched_trades,
    COUNT(*) - SUM(matched_flag) AS exception_trades,
    ROUND(
        100.0 * SUM(matched_flag) / COUNT(*), 2
    ) AS match_rate_percentage

FROM reconciliation
GROUP BY counterparty
ORDER BY exception_trades DESC;