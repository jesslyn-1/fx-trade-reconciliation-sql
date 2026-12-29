-- FX TRADE RECONCILIATION
-- Compare internal records against counterparty records

SELECT
    i.trade_id,
    i.currency_pair,
    i.buy_sell,
    i.amount AS internal_amount,
    c.amount AS counterparty_amount,
    i.settlement_date AS internal_settlement,
    c.settlement_date AS counterparty_settlement,
    c.status AS counterparty_status,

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

ORDER BY i.trade_id;