CREATE TABLE Customers (
    CustomerID       VARCHAR(20) PRIMARY KEY,
    FirstName        VARCHAR(50),
    LastName         VARCHAR(50),
    DateOfBirth      DATE,
    Gender           VARCHAR(10),
    Email            VARCHAR(100),
    Phone            VARCHAR(20),
    City             VARCHAR(50),
    State            VARCHAR(50),
    CustomerStatus   VARCHAR(20),
    CreatedAt        DATETIME2,
    ModifiedAt       DATETIME2
);

CREATE TABLE Accounts (
    AccountID        VARCHAR(20) PRIMARY KEY,
    CustomerID       VARCHAR(20),
    AccountType      VARCHAR(30),
    AccountStatus    VARCHAR(20),
    OpeningDate      DATE,
    CurrentBalance   DECIMAL(18,2),
    CreatedAt        DATETIME2,
    ModifiedAt       DATETIME2
);

CREATE TABLE Transactions (
    TransactionID     VARCHAR(30) PRIMARY KEY,
    AccountID         VARCHAR(20),
    TransactionType   VARCHAR(30),
    Amount            DECIMAL(18,2),
    TransactionDate   DATETIME2,
    TransactionStatus VARCHAR(20),
    CreatedAt         DATETIME2,
    ModifiedAt        DATETIME2
);

CREATE TABLE Loans (
    LoanID             VARCHAR(20) PRIMARY KEY,
    CustomerID         VARCHAR(20),
    LoanType           VARCHAR(30),
    PrincipalAmount    DECIMAL(18,2),
    OutstandingAmount  DECIMAL(18,2),
    InterestRate       DECIMAL(5,2),
    LoanStatus         VARCHAR(20),
    StartDate          DATE,
    EndDate            DATE,
    CreatedAt          DATETIME2,
    ModifiedAt         DATETIME2
);

CREATE TABLE LoanPayments (
    PaymentID       VARCHAR(30) PRIMARY KEY,
    LoanID          VARCHAR(20),
    PaymentAmount   DECIMAL(18,2),
    PaymentDate     DATETIME2,
    PaymentStatus   VARCHAR(20),
    CreatedAt       DATETIME2,
    ModifiedAt      DATETIME2
);

CREATE TABLE CreditCards (
    CardID       VARCHAR(20) PRIMARY KEY,
    CustomerID   VARCHAR(20),
    CardType      VARCHAR(30),
    CreditLimit   DECIMAL(18,2),
    CardStatus    VARCHAR(20),
    IssueDate     DATE,
    ExpiryDate    DATE,
    CreatedAt     DATETIME2,
    ModifiedAt    DATETIME2
);
