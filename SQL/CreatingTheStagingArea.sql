-- Creating the Staging Table for impporting the data

CREATE TABLE dbo.StgTelcoCustomer
(
    customerID       NVARCHAR(50) NOT NULL,
    gender           NVARCHAR(20),
    SeniorCitizen    NVARCHAR(10),
    Partner          NVARCHAR(10),
    Dependents       NVARCHAR(10),
    tenure           NVARCHAR(20),
    PhoneService     NVARCHAR(30),
    MultipleLines    NVARCHAR(40),
    InternetService  NVARCHAR(40),
    OnlineSecurity   NVARCHAR(40),
    OnlineBackup     NVARCHAR(40),
    DeviceProtection NVARCHAR(40),
    TechSupport      NVARCHAR(40),
    StreamingTV      NVARCHAR(40),
    StreamingMovies  NVARCHAR(40),
    Contract         NVARCHAR(40),
    PaperlessBilling NVARCHAR(20),
    PaymentMethod    NVARCHAR(60),
    MonthlyCharges   NVARCHAR(30),
    TotalCharges     NVARCHAR(30),
    Churn            NVARCHAR(10)
);
GO

-- Evaluating the structure

USE TelcoChurnBI;
GO

EXEC sp_help 'dbo.StgTelcoCustomer';