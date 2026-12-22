-- index for better SQL performance


CREATE NONCLUSTERED INDEX IX_Fact_ServiceKey
ON dbo.FactCustomerChurn(ServiceKey);

CREATE NONCLUSTERED INDEX IX_Fact_ContractPaymentKey
ON dbo.FactCustomerChurn(ContractPaymentKey);