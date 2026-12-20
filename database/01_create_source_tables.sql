
-- =====================================================
-- Project: Banking Data Warehouse Modernization
-- Source System: Global Trust Bank
-- Purpose: Create relational banking source tables
-- =====================================================

-- 1. CUSTOMERS
CREATE TABLE Customers (
    CustomerID       VARCHAR(20) PRIMARY KEY,
    FirstName        VARCHAR(50) NOT NULL,
    LastName         VARCHAR(50) NOT NULL,
    DateOfBirth      DATE,
    Gender           VARCHAR(10),
    Email            VARCHAR(100),
    Phone            VARCHAR(20),
    City             VARCHAR(50),
    State            VARCHAR(50),
    CustomerStatus   VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    CreatedAt        DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    ModifiedAt       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

-- 2. ACCOUNTS
CREATE TABLE Accounts (
    AccountID        VARCHAR(20) PRIMARY KEY,
    CustomerID       VARCHAR(20) NOT NULL,
    AccountType      VARCHAR(30) NOT NULL,
    AccountStatus    VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    OpeningDate      DATE NOT NULL,
    CurrentBalance   DECIMAL(18,2) NOT NULL DEFAULT 0,
    CreatedAt        DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    ModifiedAt       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),

    CONSTRAINT FK_Accounts_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    CONSTRAINT CK_Accounts_Balance
        CHECK (CurrentBalance >= 0)
);

-- 3. TRANSACTIONS
CREATE TABLE Transactions (
    TransactionID     VARCHAR(30) PRIMARY KEY,
    AccountID         VARCHAR(20) NOT NULL,
    TransactionType   VARCHAR(30) NOT NULL,
    Amount            DECIMAL(18,2) NOT NULL,
    TransactionDate   DATETIME2 NOT NULL,
    TransactionStatus VARCHAR(20) NOT NULL,
    CreatedAt         DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    ModifiedAt        DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),

    CONSTRAINT FK_Transactions_Accounts
        FOREIGN KEY (AccountID)
        REFERENCES Accounts(AccountID),

    CONSTRAINT CK_Transactions_Amount
        CHECK (Amount > 0)
);

-- 4. LOANS
CREATE TABLE Loans (
    LoanID              VARCHAR(20) PRIMARY KEY,
    CustomerID          VARCHAR(20) NOT NULL,
    LoanType            VARCHAR(30) NOT NULL,
    PrincipalAmount     DECIMAL(18,2) NOT NULL,
    OutstandingAmount   DECIMAL(18,2) NOT NULL,
    InterestRate        DECIMAL(5,2) NOT NULL,
    LoanStatus          VARCHAR(20) NOT NULL,
    StartDate           DATE NOT NULL,
    EndDate             DATE,
    CreatedAt           DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    ModifiedAt          DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),

    CONSTRAINT FK_Loans_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    CONSTRAINT CK_Loans_Amounts
        CHECK (
            PrincipalAmount > 0
            AND OutstandingAmount >= 0
            AND OutstandingAmount <= PrincipalAmount
        ),

    CONSTRAINT CK_Loans_InterestRate
        CHECK (InterestRate >= 0)
);

-- 5. LOAN PAYMENTS
CREATE TABLE LoanPayments (
    PaymentID       VARCHAR(30) PRIMARY KEY,
    LoanID          VARCHAR(20) NOT NULL,
    PaymentAmount   DECIMAL(18,2) NOT NULL,
    PaymentDate     DATETIME2 NOT NULL,
    PaymentStatus   VARCHAR(20) NOT NULL,
    CreatedAt       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    ModifiedAt      DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),

    CONSTRAINT FK_LoanPayments_Loans
        FOREIGN KEY (LoanID)
        REFERENCES Loans(LoanID),

    CONSTRAINT CK_LoanPayments_Amount
        CHECK (PaymentAmount > 0)
);

-- 6. CREDIT CARDS
CREATE TABLE CreditCards (
    CardID       VARCHAR(20) PRIMARY KEY,
    CustomerID   VARCHAR(20) NOT NULL,
    CardType     VARCHAR(30) NOT NULL,
    CreditLimit  DECIMAL(18,2) NOT NULL,
    CardStatus   VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    IssueDate    DATE NOT NULL,
    ExpiryDate   DATE NOT NULL,
    CreatedAt    DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    ModifiedAt   DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),

    CONSTRAINT FK_CreditCards_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    CONSTRAINT CK_CreditCards_Limit
        CHECK (CreditLimit > 0),

    CONSTRAINT CK_CreditCards_Dates
        CHECK (ExpiryDate > IssueDate)
);
