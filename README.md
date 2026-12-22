# Telco Customer Churn Analysis
### Customer Analytics & Business Intelligence | SQL Server & Power BI

## Project Overview

This project focuses on analyzing customer behavior, identifying churn patterns, and generating business insights from a telecommunications customer dataset.

The goal is to transform raw customer data into a structured analytical dataset and develop an interactive Power BI dashboard that supports customer segmentation, revenue analysis, and business decision-making.

The project demonstrates an end-to-end Business Intelligence workflow using **Microsoft SQL Server and Power BI**, with an emphasis on data quality, dimensional modeling, SQL querying, and business KPI development.

## Business Problem

Customer retention is a major challenge for telecommunications companies. Understanding customer characteristics, service preferences, contract types, and spending behavior can help businesses identify potential retention opportunities.

This project addresses the following business questions:

- What is the overall customer distribution?
- Which customer segments generate the highest revenue?
- How do contract types influence customer retention?
- Which internet services are associated with different customer spending patterns?
- What are the key demographic characteristics of the customer base?
- How can business KPIs support better customer management decisions?

## Dataset Description

The project uses the **Telco Customer Churn** dataset, containing 7,043 customer records and 21 original attributes.

The dataset includes:

| Category | Features |
|---|---|
| Customer Demographics | Gender, SeniorCitizen, Partner, Dependents |
| Customer Services | PhoneService, MultipleLines, InternetService |
| Additional Services | OnlineSecurity, OnlineBackup, DeviceProtection, TechSupport, StreamingTV, StreamingMovies |
| Contract & Billing | Contract, PaperlessBilling, PaymentMethod |
| Financial Information | MonthlyCharges, TotalCharges |
| Customer Lifecycle | Tenure |
| Churn Information | Churn |

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft SQL Server | Data storage, transformation, and querying |
| SQL / T-SQL | Data cleaning, validation, and analytical queries |
| Power BI Desktop | Interactive dashboard development |
| DAX | Business KPI calculations and analytical measures |
| Power Query | Data transformation and preparation |

## Project Workflow

### 1. Data Preparation & Staging

- Imported the raw Telco dataset into SQL Server.
- Created a staging table.
- Examined column data types and data structure.
- Performed initial data profiling.
- Identified missing values and potential data quality issues.

### 2. Data Cleaning

- Investigated missing and invalid values.
- Reviewed the `TotalCharges` column and its data type.
- Validated customer identifiers.
- Checked data consistency and uniqueness.
- Prepared the dataset for analytical processing.

### 3. Dimensional Modeling

- Designed an analytical data structure.
- Organized customer information for reporting.
- Prepared the data model for Power BI integration.

### 4. SQL Analysis

Used SQL Server to explore customer behavior and calculate analytical metrics.

Key analytical areas include:

- Customer segmentation
- Contract distribution
- Internet service analysis
- Payment method analysis
- Customer tenure analysis
- Revenue analysis
- Customer churn analysis

### 5. Power BI Dashboard

Developed an interactive dashboard to translate analytical results into business insights.

The dashboard focuses on:

**Customer Analytics**
- Total Customers
- Average Customer Tenure
- Average Monthly Charges
- Customer Demographics
- Contract Distribution
- Internet Service Distribution
- Payment Method Analysis

**Business Performance**
- Average Revenue Per User (ARPU)
- Customer Retention Rate
- Average Customer Lifetime Revenue
- Revenue Contribution by Contract
- Average Revenue by Internet Service

## Key Business KPIs

| KPI | Description |
|---|---|
| ARPU | Average monthly revenue per customer |
| Retention Rate | Percentage of customers who have not churned |
| Average Customer Lifetime Revenue | Average historical charges per customer |
| Average Tenure | Average customer relationship duration |
| Total Monthly Revenue | Sum of current monthly customer charges |

## Repository Structure

```text
TelcoChurn-Project/
│
├── Dataset/
│   └── Raw/
│       └── Telco Customer Churn Dataset
│
├── SQL/
│   └── SQL Scripts
│
├── dashborad.pbix
│
└── README.md
```

## How to Run the Project

### Prerequisites

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Microsoft Power BI Desktop

### Steps

1. Clone the repository:

```bash
git clone https://github.com/naderrz/TelcoChurn-Project.git
```

2. Open SQL Server Management Studio.

3. Execute the SQL scripts available in the `SQL` directory according to the project workflow.

4. Open the Power BI file:

```text
dashborad.pbix
```

5. Configure the SQL Server data source if required.

6. Refresh the dataset and explore the dashboard.

## Skills Demonstrated

- SQL Server & T-SQL
- Data Cleaning and Data Validation
- Data Transformation
- Dimensional Data Modeling
- Business Intelligence
- Power BI Dashboard Development
- DAX Measures
- Customer Segmentation
- Business KPI Analysis
- Data-Driven Decision Making

## Project Objective

This project demonstrates how raw telecommunications customer data can be transformed into structured information and actionable business insights using SQL Server and Power BI.

The ultimate objective is to support better customer understanding, revenue analysis, and customer retention strategies through data-driven decision-making.

---

**Author:** Nader  
**GitHub:** [@naderrz](https://github.com/naderrz)

**Tools:** SQL Server | Power BI | DAX | T-SQL
