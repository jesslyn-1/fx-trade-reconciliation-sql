-- RECONCILIATION KPI ANALYSIS

WITH reconciliation AS (
    SELECT
        i.trade_id,
        CASE
            WHEN c.trade_id IS NULL THEN 'Exception'
            WHEN i.amount <> c.amount THEN 'Exception'
            WHEN i.settlement_date <> c.settlement_date THEN 'Exception'
            WHEN c.status <> 'CONFIRMED' THEN 'Exception'
            ELSE 'Matched'
        END AS reconciliation_status
    FROM internal_trades i
    LEFT JOIN counterparty_trades c
        ON i.trade_id = c.trade_id
)

SELECT
    COUNT(*) AS total_trades,

    SUM(CASE
        WHEN reconciliation_status = 'Matched'
        THEN 1 ELSE 0
    END) AS matched_trades,

    SUM(CASE
        WHEN reconciliation_status = 'Exception'
        THEN 1 ELSE 0
    END) AS exception_trades,

    ROUND(
        100.0 * SUM(
            CASE WHEN reconciliation_status = 'Matched'
            THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS match_rate_percentage

FROM reconciliation;