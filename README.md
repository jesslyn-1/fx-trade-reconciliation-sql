# FX Trade Reconciliation – SQL Project

## 1. Project Overview

This project simulates a financial operations reconciliation process by comparing internal FX trade records against counterparty records.

The objective is to identify trade discrepancies, monitor reconciliation performance and highlight outstanding exceptions requiring investigation.

**Tools:** SQLite, SQL, Acode

**Dataset:** Simulated FX trade records (not actual financial data).

## 2. Business Problem

Financial operations teams need to ensure that internal trade records match counterparty records.

Discrepancies may arise from:
- Missing counterparty trades
- Incorrect trade amounts
- Settlement date differences
- Unconfirmed trade statuses

This project uses SQL to identify and analyse these exceptions.

## 3. Dataset

Two tables were created:

**internal_trades**
- Trade ID
- Trade date
- Currency pair
- Buy/Sell
- Amount
- Settlement date
- Counterparty

**counterparty_trades**
- Counterparty trade ID
- Trade ID
- Currency pair
- Buy/Sell
- Amount
- Settlement date
- Counterparty
- Status

Dataset size:
- 21 internal trade records
- 19 counterparty trade records

## 4. SQL Techniques Applied

| SQL technique | Application |
|---|---|
| SELECT | Retrieve trade records |
| LEFT JOIN | Compare internal and counterparty records |
| CASE WHEN | Classify reconciliation exceptions |
| CTEs | Structure reconciliation analysis |
| GROUP BY | Analyse exception categories |
| COUNT and SUM | Calculate reconciliation KPIs |
| RANK() OVER | Rank counterparties by exceptions |
| ROUND() | Calculate match rates |

## 5. Key Findings

Based on the reconstructed dataset:

- Total internal trades: 21
- Matched trades: 16
- Exception trades: 5
- Reconciliation match rate: 76.19%

Identified exception types:
- Missing counterparty trades
- Amount discrepancies
- Settlement date discrepancies
- Pending trade confirmation

## 6. Business Recommendations

- Investigate missing counterparty records.
- Review amount and settlement date discrepancies.
- Follow up on trades with pending confirmation.
- Monitor reconciliation rates and exception trends.
- Prioritise counterparties with higher exception volumes.

## 7. Project Files

- 01_create_tables.sql
- 02_insert_data.sql
- 03_reconciliation.sql
- 04A_exception_category_analysis.sql
- 04B_reconciliation_kpi_analysis.sql
- 05_counterparty_analysis.sql
- 06_counterparty_performance_summary.sql
