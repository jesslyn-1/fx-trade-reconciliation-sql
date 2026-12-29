-- COUNTERPARTY EXCEPTION RANKING

WITH reconciliation AS (
    SELECT
        i.trade_id,
        i.counterparty,
        CASE
            WHEN c.trade_id IS NULL THEN 1
            WHEN i.amount <> c.amount THEN 1
            WHEN i.settlement_date <> c.settlement_date THEN 1
            WHEN c.status <> 'CONFIRMED' THEN 1
            ELSE 0
        END AS exception_flag
    FROM internal_trades i
    LEFT JOIN counterparty_trades c
        ON i.trade_id = c.trade_id
),

counterparty_summary AS (
    SELECT
        counterparty,
        COUNT(*) AS total_trades,
        SUM(exception_flag) AS exception_count
    FROM reconciliation
    GROUP BY counterparty
)

SELECT
    counterparty,
    total_trades,
    exception_count,
    RANK() OVER (
        ORDER BY exception_count DESC
    ) AS exception_rank
FROM counterparty_summary
ORDER BY exception_rank;