CREATE TABLE internal_trades (
    trade_id TEXT PRIMARY KEY,
    trade_date TEXT,
    currency_pair TEXT,
    buy_sell TEXT,
    amount REAL,
    settlement_date TEXT,
    counterparty TEXT
);

CREATE TABLE counterparty_trades (
    counterparty_trade_id TEXT PRIMARY KEY,
    trade_id TEXT,
    currency_pair TEXT,
    buy_sell TEXT,
    amount REAL,
    settlement_date TEXT,
    counterparty TEXT,
    status TEXT
);