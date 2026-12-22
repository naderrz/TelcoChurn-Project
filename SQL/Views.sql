-- Views For Quick Reports

-- 1. View for joining the tables together for faster Reports
-- This will help query operation wat faster in Sql with just refering to this view

CREATE VIEW dbo.vw_CustomerChurnDetail
AS
SELECT
    dc.CustomerKey,
    dc.customerID,
    dc.gender,
    dc.SeniorCitizen,
    dc.Partner,
    dc.Dependents,

    ds.ServiceKey,
    ds.PhoneService,
    ds.MultipleLines,
    ds.InternetService,
    ds.OnlineSecurity,
    ds.OnlineBackup,
    ds.DeviceProtection,
    ds.TechSupport,
    ds.StreamingTV,
    ds.StreamingMovies,

    dcp.ContractPaymentKey,
    dcp.Contract,
    dcp.PaperlessBilling,
    dcp.PaymentMethod,

    f.Tenure,
    f.MonthlyCharges,
    f.TotalCharges,
    f.ChurnFlag

FROM dbo.FactCustomerChurn AS f

INNER JOIN dbo.DimCustomer AS dc
    ON f.CustomerKey = dc.CustomerKey

INNER JOIN dbo.DimService AS ds
    ON f.ServiceKey = ds.ServiceKey

INNER JOIN dbo.DimContractPayment AS dcp
    ON f.ContractPaymentKey = dcp.ContractPaymentKey;
-- for Output we just call this
SELECT *
FROM vw_CustomerChurnDetail

-- 2. View For Managerial KPIs 

CREATE VIEW dbo.vw_Churn_KPIs
AS
SELECT
    COUNT(*) AS TotalCustomers,

    SUM(CASE WHEN ChurnFlag = 1 THEN 1 ELSE 0 END)
        AS ChurnedCustomers,

    SUM(CASE WHEN ChurnFlag = 0 THEN 1 ELSE 0 END)
        AS RetainedCustomers,

    CAST(
        100.0 * SUM(CASE WHEN ChurnFlag = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS ChurnRate,

    CAST(AVG(CAST(Tenure AS DECIMAL(10,2))) AS DECIMAL(10,2))
        AS AvgTenure,

    CAST(AVG(MonthlyCharges) AS DECIMAL(10,2))
        AS AvgMonthlyCharges,

    CAST(
        SUM(CASE WHEN ChurnFlag = 1 THEN MonthlyCharges ELSE 0 END)
        AS DECIMAL(12,2)
    ) AS RevenueAtRisk

FROM dbo.FactCustomerChurn;

-- for Output we just call this
SELECT *
FROM vw_Churn_KPIs
