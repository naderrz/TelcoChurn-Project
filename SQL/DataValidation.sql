-- Data Validaticon After Importing The data into the Staging Area with Sql Server Wizard

-- Checking the  number if Rows

SELECT COUNT(*) AS TotalRecords
FROM StgTelcoCustomer;

-- Checking The number of Columns

SELECT TOP 5 
	*
FROM StgTelcoCustomer

-- Checking The Uniqueness of Customers

SELECT 
	COUNT(*) AS Total_Records,
	COUNT(DISTINCT customerID) AS Unique_Customes,
	(COUNT(*) - COUNT(DISTINCT customerID)) AS DuplicateRows
FROM StgTelcoCustomer

-- Checking Null or Empty values

SELECT
	SUM(CASE 
		WHEN customerID IS NULL THEN 1 ELSE 0
	END) AS NullCustomerIDS,
	SUM(CASE
		WHEN NULLIF(LTRIM(RTRIM(Totalcharges)),'') IS NULL THEN 1 ELSE 0
		END) AS Blanktotalcharges,
	SUM(CASE
		WHEN NULLIF(LTRIM(RTRIM(gender)),'') IS NULL THEN 1 ELSE 0
		END) AS Blankgenders
FROM StgTelcoCustomer

-- Checking the values on the Churn column

SELECT
	Churn,
	COUNT(*) AS churncount
FROM StgTelcoCustomer
GROUP BY Churn

-- Checking Whether columns datatype is convertable or not

SELECT
    COUNT(*) AS TotalRows,

    SUM(CASE
        WHEN TRY_CONVERT(INT, tenure) IS NULL
        THEN 1 ELSE 0
    END) AS InvalidTenure,

    SUM(CASE
        WHEN TRY_CONVERT(DECIMAL(10,2), MonthlyCharges) IS NULL
        THEN 1 ELSE 0
    END) AS InvalidMonthlyCharges,

    SUM(CASE
        WHEN TRY_CONVERT(DECIMAL(12,2), TotalCharges) IS NULL
             AND NULLIF(LTRIM(RTRIM(TotalCharges)), '') IS NOT NULL
        THEN 1 ELSE 0
    END) AS InvalidTotalCharges

FROM dbo.StgTelcoCustomer;