# Architecture

## End-to-End Flow

Azure SQL Database
        ↓
Azure Data Factory (metadata-driven ForEach)
        ↓
ADLS Gen2 (landing CSVs)
        ↓
Azure Databricks (PySpark + Delta Lake)
        ↓
Bronze → Silver → Gold
        ↓
Reporting / BI

## Medallion Layers

- **Bronze:** Raw Delta tables from landing CSVs, ingestion metadata preserved
- **Silver:** Cleaned, validated, deduplicated; SCD2 on Customers, Accounts, Loans, CreditCards; quarantine for invalid rows
- **Gold:** Dimensional star schema (DimCustomer, DimAccount, DimLoan, DimCreditCard, FactTransactions, FactLoanPayments)

## Metadata-Driven Design

- `banking.ControlTable` drives all table configs
- ADF Lookup → ForEach → If Condition (FULL/INCREMENTAL) → Copy → Audit SPs → Notebook
- Notebook is parameterized via `table_name` and `folder_name` widgets passed from ADF `@item()` expressions

## Audit & Reliability

- `banking.LoadAudit` tracks every run (start, end, rows, status, error)
- Watermark updates only after successful copy
- Failed loads log errors and abort the table iteration
