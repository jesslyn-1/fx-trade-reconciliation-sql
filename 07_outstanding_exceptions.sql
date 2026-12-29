-- OUTSTANDING RECONCILIATION EXCEPTIONS

SELECT
    i.trade_id,
    i.counterparty,
    i.currency_pair,
    i.amount AS internal_amount,
    c.amount AS counterparty_amount,
    i.settlement_date AS internal_settlement,
    c.settlement_date AS counterparty_settlement,
    c.status,

    CASE
        WHEN c.trade_id IS NULL
            THEN 'Contact counterparty - missing trade'

        WHEN i.amount <> c.amount
            THEN 'Investigate amount discrepancy'

        WHEN i.settlement_date <> c.settlement_date
            THEN 'Confirm settlement date'

        WHEN c.status <> 'CONFIRMED'
            THEN 'Follow up on trade confirmation'

    END AS recommended_action

FROM internal_trades i

LEFT JOIN counterparty_trades c
    ON i.trade_id = c.trade_id

WHERE
    c.trade_id IS NULL
    OR i.amount <> c.amount
    OR i.settlement_date <> c.settlement_date
    OR c.status <> 'CONFIRMED'

ORDER BY i.trade_id;