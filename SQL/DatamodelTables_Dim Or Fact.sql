-- Creating the Dim & Fact tables

CREATE TABLE dbo.DimCustomer
(
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY,
    customerID NVARCHAR(50) NOT NULL UNIQUE,
    gender NVARCHAR(20),
    SeniorCitizen BIT,
    Partner NVARCHAR(10),
    Dependents NVARCHAR(10)
);


CREATE TABLE dbo.DimService
(
    ServiceKey INT IDENTITY(1,1) PRIMARY KEY,
    PhoneService NVARCHAR(10),
    MultipleLines NVARCHAR(30),
    InternetService NVARCHAR(30),
    OnlineSecurity NVARCHAR(30),
    OnlineBackup NVARCHAR(30),
    DeviceProtection NVARCHAR(30),
    TechSupport NVARCHAR(30),
    StreamingTV NVARCHAR(30),
    StreamingMovies NVARCHAR(30)
);



CREATE TABLE dbo.DimContractPayment
(
    ContractPaymentKey INT IDENTITY(1,1) PRIMARY KEY,
    Contract NVARCHAR(30),
    PaperlessBilling NVARCHAR(10),
    PaymentMethod NVARCHAR(50)
);

----------------------------------------------

CREATE TABLE dbo.FactCustomerChurn
(
    CustomerKey INT NOT NULL,
    ServiceKey INT NOT NULL,
    ContractPaymentKey INT NOT NULL,

    Tenure INT NOT NULL,
    MonthlyCharges DECIMAL(10,2) NOT NULL,
    TotalCharges DECIMAL(10,2) NULL,
    ChurnFlag BIT NOT NULL,

    CONSTRAINT PK_FactCustomerChurn
        PRIMARY KEY (CustomerKey),

    CONSTRAINT FK_Fact_Customer
        FOREIGN KEY (CustomerKey)
        REFERENCES dbo.DimCustomer(CustomerKey),

    CONSTRAINT FK_Fact_Service
        FOREIGN KEY (ServiceKey)
        REFERENCES dbo.DimService(ServiceKey),

    CONSTRAINT FK_Fact_ContractPayment
        FOREIGN KEY (ContractPaymentKey)
        REFERENCES dbo.DimContractPayment(ContractPaymentKey),

    CONSTRAINT CK_Fact_Tenure
        CHECK (Tenure >= 0),

    CONSTRAINT CK_Fact_MonthlyCharges
        CHECK (MonthlyCharges >= 0),

    CONSTRAINT CK_Fact_TotalCharges
        CHECK (TotalCharges IS NULL OR TotalCharges >= 0)
);



SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo'
AND TABLE_NAME IN
(
    'DimCustomer',
    'DimService',
    'DimContractPayment',
    'FactCustomerChurn'
)
ORDER BY TABLE_NAME;



--Insterting the data

INSERT INTO dbo.DimCustomer
(
    customerID,
    gender,
    SeniorCitizen,
    Partner,
    Dependents
)
SELECT DISTINCT
    customerID,
    gender,
    SeniorCitizen,
    Partner,
    Dependents
FROM dbo.CleanTelcoCustomer;




INSERT INTO dbo.DimService
(
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies
)
SELECT DISTINCT
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies
FROM dbo.CleanTelcoCustomer;



INSERT INTO dbo.DimContractPayment
(
    Contract,
    PaperlessBilling,
    PaymentMethod
)
SELECT DISTINCT
    Contract,
    PaperlessBilling,
    PaymentMethod
FROM dbo.CleanTelcoCustomer;


-- number of rows for each table

SELECT
    'DimCustomer' AS TableName,
    COUNT(*) AS TotalRows
FROM dbo.DimCustomer

UNION ALL

SELECT
    'DimService',
    COUNT(*)
FROM dbo.DimService

UNION ALL

SELECT
    'DimContractPayment',
    COUNT(*)
FROM dbo.DimContractPayment;


-- top 10 rows for each table

SELECT TOP 10 *
FROM dbo.DimCustomer;

SELECT TOP 10 *
FROM dbo.DimService;

SELECT TOP 10 *
FROM dbo.DimContractPayment;


-- connecting clean table & Dim tables into the fact table

INSERT INTO dbo.FactCustomerChurn
(
    CustomerKey,
    ServiceKey,
    ContractPaymentKey,
    Tenure,
    MonthlyCharges,
    TotalCharges,
    ChurnFlag
)
SELECT
    dc.CustomerKey,
    ds.ServiceKey,
    dcp.ContractPaymentKey,
    c.Tenure,
    c.MonthlyCharges,
    c.TotalCharges,
    c.Churn
FROM dbo.CleanTelcoCustomer AS c

INNER JOIN dbo.DimCustomer AS dc
    ON c.customerID = dc.customerID

INNER JOIN dbo.DimService AS ds
    ON c.PhoneService = ds.PhoneService
    AND c.MultipleLines = ds.MultipleLines
    AND c.InternetService = ds.InternetService
    AND c.OnlineSecurity = ds.OnlineSecurity
    AND c.OnlineBackup = ds.OnlineBackup
    AND c.DeviceProtection = ds.DeviceProtection
    AND c.TechSupport = ds.TechSupport
    AND c.StreamingTV = ds.StreamingTV
    AND c.StreamingMovies = ds.StreamingMovies

INNER JOIN dbo.DimContractPayment AS dcp
    ON c.Contract = dcp.Contract
    AND c.PaperlessBilling = dcp.PaperlessBilling
    AND c.PaymentMethod = dcp.PaymentMethod;


-- validation

SELECT
    COUNT(*) AS TotalFactRows,
    COUNT(DISTINCT CustomerKey) AS UniqueCustomers,
    SUM(CASE WHEN ChurnFlag = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
    SUM(CASE WHEN ChurnFlag = 0 THEN 1 ELSE 0 END) AS RetainedCustomers
FROM dbo.FactCustomerChurn;