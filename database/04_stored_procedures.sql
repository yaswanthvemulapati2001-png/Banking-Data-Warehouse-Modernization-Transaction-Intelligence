-- =====================================================
-- Project: Banking Data Warehouse Modernization
-- Purpose: Audit and watermark stored procedures
-- =====================================================

CREATE PROCEDURE banking.usp_StartLoadAudit
    @PipelineRunID VARCHAR(100),
    @SourceSchema  VARCHAR(50),
    @SourceTable   VARCHAR(100),
    @SinkFolder    VARCHAR(100),
    @LoadType      VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO banking.LoadAudit
    (
        PipelineRunID,
        SourceSchema,
        SourceTable,
        SinkFolder,
        LoadType,
        LoadStartTime,
        LoadStatus
    )
    VALUES
    (
        @PipelineRunID,
        @SourceSchema,
        @SourceTable,
        @SinkFolder,
        @LoadType,
        SYSDATETIME(),
        'RUNNING'
    );
END;
GO


CREATE PROCEDURE banking.usp_EndLoadAudit
    @PipelineRunID VARCHAR(100),
    @SourceSchema  VARCHAR(50),
    @SourceTable   VARCHAR(100),
    @RowsRead      BIGINT = NULL,
    @RowsCopied    BIGINT = NULL,
    @LoadStatus    VARCHAR(20),
    @ErrorMessage  NVARCHAR(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE banking.LoadAudit
    SET
        LoadEndTime  = SYSDATETIME(),
        RowsRead     = @RowsRead,
        RowsCopied   = @RowsCopied,
        LoadStatus   = @LoadStatus,
        ErrorMessage = @ErrorMessage
    WHERE PipelineRunID = @PipelineRunID
      AND SourceSchema  = @SourceSchema
      AND SourceTable   = @SourceTable
      AND LoadStatus    = 'RUNNING';

    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50001, 'No matching RUNNING audit record found.', 1;
    END;
END;
GO


CREATE OR ALTER PROCEDURE banking.usp_UpdateIncrementalWatermark
    @SourceSchema  SYSNAME,
    @SourceTable   SYSNAME,
    @NewWatermark  DATETIME2(7)
AS
BEGIN
    SET NOCOUNT ON;

    IF @NewWatermark IS NULL
    BEGIN
        THROW 50001, 'Incremental watermark cannot be NULL.', 1;
    END;

    UPDATE banking.ControlTable
    SET
        LastWatermarkValue =
            CASE
                WHEN LastWatermarkValue IS NULL
                     OR LastWatermarkValue < @NewWatermark
                THEN @NewWatermark
                ELSE LastWatermarkValue
            END,
        ModifiedDate = SYSDATETIME()
    WHERE SourceSchema = @SourceSchema
      AND SourceTable  = @SourceTable
      AND IsActive     = 1;

    IF @@ROWCOUNT <> 1
    BEGIN
        THROW 50002, 'Watermark update failed. ControlTable record not found.', 1;
    END;
END;
GO
