-- Analytical Business Queries

-- 1. Churn Analysis base on the contract type

SELECT 
	cp.Contract,
	SUM(CASE
			WHEN fc.ChurnFlag = 1 THEN 1 ELSE 0
		END) AS ChurnCount,
	COUNT(fc.CustomerKey) AS CustomerCount,
	CAST(100.0 * SUM(CASE 
					WHEN fc.ChurnFlag = 1 THEN 1 ELSE 0
					END)/COUNT(fc.CustomerKey)  AS DECIMAL(10,2)) AS churn_rate
FROM FactCustomerChurn fc
INNER JOIN DimContractPayment cp ON fc.ContractPaymentKey = cp.ContractPaymentKey
GROUP BY cp.Contract;


-- 2. Churn Analysis base on the internet type

SELECT
	S.InternetService,
	SUM(CASE
			WHEN fc.ChurnFlag = 1 THEN 1 ELSE 0
		END) AS ChurnCount,
	COUNT(fc.CustomerKey) AS CustomerCount,
	CAST(100.0 * SUM(CASE 
					WHEN fc.ChurnFlag = 1 THEN 1 ELSE 0
					END)/COUNT(fc.CustomerKey)  AS DECIMAL(10,2)) AS churn_rate
FROM FactCustomerChurn fc
INNER JOIN DimService s ON fc.ServiceKey = s.ServiceKey
GROUP BY S.InternetService
ORDER BY churn_rate DESC;


-- 3. Churn Analysis base on the tenure time

SELECT 
	(CASE 
		WHEN Tenure <= 12 THEN '0-12 months'
		WHEN Tenure > 24 THEN '+24 months'
		ELSE '13-24 months'
	END) AS tenure_time,
	SUM(CASE
			WHEN ChurnFlag = 1 THEN 1 ELSE 0
		END) AS ChurnCount,
	COUNT(CustomerKey) AS CustomerCount,
	CAST(100.0 * SUM(CASE 
					WHEN ChurnFlag = 1 THEN 1 ELSE 0
					END)/COUNT(CustomerKey)  AS DECIMAL(10,2)) AS churn_rate

FROM FactCustomerChurn
GROUP BY (CASE 
		WHEN Tenure <= 12 THEN '0-12 months'
		WHEN Tenure > 24 THEN '+24 months'
		ELSE '13-24 months'
	END)
ORDER BY churn_rate DESC;


-- 4. Churn Analysis base on the payment type


SELECT 
	cp.PaymentMethod,
	SUM(CASE
			WHEN f.ChurnFlag = 1 THEN 1 ELSE 0
		END) AS ChurnCount,
	COUNT(f.CustomerKey) AS CustomerCount,
	CAST(100.0 * SUM(CASE 
					WHEN f.ChurnFlag = 1 THEN 1 ELSE 0
					END)/COUNT(f.CustomerKey)  AS DECIMAL(10,2)) AS churn_rate
FROM FactCustomerChurn f
INNER JOIN DimContractPayment cp ON f.ContractPaymentKey = cp.ContractPaymentKey
GROUP BY cp.PaymentMethod
ORDER BY churn_rate DESC;


-- 5. Churn Analysis base on the Tech-support type

SELECT
	s.TechSupport,
	SUM(CASE
			WHEN f.ChurnFlag = 1 THEN 1 ELSE 0
		END) AS ChurnCount,
	COUNT(f.CustomerKey) AS CustomerCount,
	CAST(100.0 * SUM(CASE 
					WHEN f.ChurnFlag = 1 THEN 1 ELSE 0
					END)/COUNT(f.CustomerKey)  AS DECIMAL(10,2)) AS churn_rate
FROM FactCustomerChurn f
INNER JOIN DimService s ON f.ServiceKey = s.ServiceKey
GROUP BY s.TechSupport
ORDER BY churn_rate DESC;