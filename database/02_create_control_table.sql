-- =====================================================
-- Project: Banking Data Warehouse Modernization
-- Purpose: Metadata-driven ADF control table
-- =====================================================

CREATE TABLE banking.ControlTable
(
    TableID              INT IDENTITY(1,1) PRIMARY KEY,
    SourceSchema         VARCHAR(100) NOT NULL,
    SourceTable          VARCHAR(100) NOT NULL,
    SinkFolder           VARCHAR(200) NOT NULL,
    FileFormat           VARCHAR(20) NOT NULL DEFAULT 'CSV',
    LoadType             VARCHAR(20) NOT NULL DEFAULT 'FULL',
    WatermarkColumn      VARCHAR(100) NULL,
    LastWatermarkValue   DATETIME2 NULL,
    IsActive             BIT NOT NULL DEFAULT 1,
    CreatedDate          DATETIME2 NOT NULL DEFAULT GETDATE(),
    ModifiedDate         DATETIME2 NULL,

    CONSTRAINT UQ_ControlTable_Source
        UNIQUE (SourceSchema, SourceTable)
);

INSERT INTO banking.ControlTable
(
    SourceSchema,
    SourceTable,
    SinkFolder,
    FileFormat,
    LoadType,
    WatermarkColumn,
    LastWatermarkValue,
    IsActive
)
VALUES
('banking', 'Customers',    'customers',    'CSV', 'FULL', NULL, NULL, 1),
('banking', 'Accounts',     'accounts',     'CSV', 'FULL', NULL, NULL, 1),
('banking', 'Transactions', 'transactions', 'CSV', 'FULL', NULL, NULL, 1),
('banking', 'Loans',        'loans',        'CSV', 'FULL', NULL, NULL, 1),
('banking', 'LoanPayments', 'loan_payments','CSV', 'FULL', NULL, NULL, 1),
('banking', 'CreditCards',  'credit_cards', 'CSV', 'FULL', NULL, NULL, 1);
