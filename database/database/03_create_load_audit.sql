-- =====================================================
-- Project: Banking Data Warehouse Modernization
-- Purpose: Execution audit table
-- =====================================================

CREATE TABLE banking.LoadAudit
(
    AuditID          BIGINT IDENTITY(1,1) PRIMARY KEY,
    PipelineRunID    VARCHAR(100) NOT NULL,
    SourceSchema     VARCHAR(50) NOT NULL,
    SourceTable      VARCHAR(100) NOT NULL,
    SinkFolder       VARCHAR(100),
    LoadType         VARCHAR(20),
    LoadStartTime    DATETIME2 NOT NULL,
    LoadEndTime      DATETIME2 NULL,
    RowsRead         BIGINT NULL,
    RowsCopied       BIGINT NULL,
    LoadStatus       VARCHAR(20) NOT NULL,
    ErrorMessage     NVARCHAR(MAX) NULL,
    CreatedAt        DATETIME2 DEFAULT SYSDATETIME()
);
