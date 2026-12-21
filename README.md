# Banking Data Warehouse Modernization & Transaction Intelligence Platform

End-to-end Azure Data Engineering project: Azure SQL → Azure Data Factory → ADLS Gen2 → Azure Databricks (PySpark + Delta Lake) → Medallion Architecture (Bronze / Silver / Gold).

## Tech Stack

- Azure SQL Database (source)
- Azure Data Factory (metadata-driven ingestion & orchestration)
- Azure Data Lake Storage Gen2
- Azure Databricks (PySpark, Delta Lake, Unity Catalog)
- SQL Server stored procedures for audit & watermark
- GitHub

## Architecture

Azure SQL Database
        ↓
Azure Data Factory
        ↓
ADLS Gen2 (landing)
        ↓
Azure Databricks
        ↓
Bronze → Silver → Gold (Delta Lake)

## Source Tables

| Table | Primary Key |
|---|---|
| Customers | CustomerID |
| Accounts | AccountID |
| Transactions | TransactionID |
| Loans | LoanID |
| LoanPayments | PaymentID |
| CreditCards | CardID |

## Ingestion Design (ADF)

- Metadata-driven via `banking.ControlTable`
- `Lookup_Active_Tables` → `ForEach1`
- Each iteration: `SP_Start_Load_Audit` → `If Condition1` (FULL vs INCREMENTAL) → Copy → Audit → `NB_Banking_DWH_Pipeline`
- Notebook activity parameterized with:
  - `table_name = @item().SourceTable`
  - `folder_name = @item().SinkFolder`
- Incremental loading uses watermark columns and only advances watermark after success

## Databricks Pipeline (NB_Banking_DWH_Pipeline)

- Parameterized widgets: `table_name`, `folder_name`
- Bronze: CSV from landing → Delta with ingestion metadata
- Silver: trimming, type casting (`try_cast`), mandatory column null handling, PK dedupe, quarantine for invalid rows, SCD Type 2 for Customers/Accounts/Loans/CreditCards, SCD Type 1 for Transactions/LoanPayments
- Gold: Star schema — DimCustomer, DimAccount, DimLoan, DimCreditCard, FactTransactions, FactLoanPayments

## Data Quality

- Primary key validation
- Mandatory column null checks
- Quarantine tables for rejected rows
- SCD Type 2 historical tracking
- Audit trail in `banking.LoadAudit`

## Repository Structure

- `database/` — source schema, control table, audit table, stored procedures
- `adf/` — ADF pipeline documentation
- `databricks/` — exported notebook
- `docs/` — architecture documentation

## Business Requirements

### BR-01: Customer 360 View
Create a consolidated customer view by integrating customer, account, loan, and credit card information.

### BR-02: Transaction Intelligence
Provide daily transaction volumes, transaction values, and successful and failed transaction summaries.

### BR-03: Financial Reconciliation
Identify missing, duplicate, and mismatched records by comparing source and processed financial data.

### BR-04: Loan Portfolio Analytics
Provide loan outstanding amounts, repayment summaries, and overdue loan information.

### BR-05: Historical Data Management
Preserve customer history and manage changes using SCD Type 1 and Type 2.

### BR-06: Automated Data Integration
Implement historical data migration and incremental ingestion using Azure Data Factory.

### BR-07: Data Quality and Reliability
Implement validation, deduplication, error handling, audit tracking, and reliable pipeline execution.
