-- Creating te clean data table


CREATE TABLE dbo.CleanTelcoCustomer
(
    customerID NVARCHAR(50) NOT NULL,
    gender NVARCHAR(20),
    SeniorCitizen BIT,
    Partner NVARCHAR(10),
    Dependents NVARCHAR(10),
    tenure INT,
    PhoneService NVARCHAR(10),
    MultipleLines NVARCHAR(30),
    InternetService NVARCHAR(30),
    OnlineSecurity NVARCHAR(30),
    OnlineBackup NVARCHAR(30),
    DeviceProtection NVARCHAR(30),
    TechSupport NVARCHAR(30),
    StreamingTV NVARCHAR(30),
    StreamingMovies NVARCHAR(30),
    Contract NVARCHAR(30),
    PaperlessBilling NVARCHAR(10),
    PaymentMethod NVARCHAR(50),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges DECIMAL(10,2),
    Churn BIT
);

-- Inserting the data into the clean table

INSERT INTO dbo.CleanTelcoCustomer
(
    customerID,
    gender,
    SeniorCitizen,
    Partner,
    Dependents,
    tenure,
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies,
    Contract,
    PaperlessBilling,
    PaymentMethod,
    MonthlyCharges,
    TotalCharges,
    Churn
)
SELECT
    customerID,
    LTRIM(RTRIM(gender)),
    CASE
        WHEN SeniorCitizen = '1' THEN 1
        WHEN SeniorCitizen = '0' THEN 0
    END,
    LTRIM(RTRIM(Partner)),
    LTRIM(RTRIM(Dependents)),
    TRY_CONVERT(INT, tenure),
    LTRIM(RTRIM(PhoneService)),
    LTRIM(RTRIM(MultipleLines)),
    LTRIM(RTRIM(InternetService)),
    LTRIM(RTRIM(OnlineSecurity)),
    LTRIM(RTRIM(OnlineBackup)),
    LTRIM(RTRIM(DeviceProtection)),
    LTRIM(RTRIM(TechSupport)),
    LTRIM(RTRIM(StreamingTV)),
    LTRIM(RTRIM(StreamingMovies)),
    LTRIM(RTRIM(Contract)),
    LTRIM(RTRIM(PaperlessBilling)),
    LTRIM(RTRIM(PaymentMethod)),
    TRY_CONVERT(DECIMAL(10,2), MonthlyCharges),
    TRY_CONVERT(
        DECIMAL(10,2),
        NULLIF(LTRIM(RTRIM(TotalCharges)), '')
    ),
    CASE
        WHEN Churn = 'Yes' THEN 1
        WHEN Churn = 'No' THEN 0
    END
FROM dbo.StgTelcoCustomer;


-- Ensuring the validation of data import

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT customerID) AS UniqueCustomers,
    COUNT(TotalCharges) AS NonNullTotalCharges,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers
FROM dbo.CleanTelcoCustomer;

-- Data Quality Control

SELECT *
FROM dbo.CleanTelcoCustomer
WHERE
    customerID IS NULL
    OR tenure IS NULL
    OR MonthlyCharges IS NULL
    OR Churn IS NULL
    OR SeniorCitizen IS NULL;