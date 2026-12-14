
# SQL Data Warehouse Project

## Project Overview

This project demonstrates the development of an end-to-end Data Warehouse using Microsoft SQL Server, following the Medallion Architecture (Bronze, Silver, and Gold layers).

The project focuses on integrating data from multiple source systems (CRM and ERP), performing ETL processes, data cleansing, transformation, and dimensional modeling to deliver business-ready data for reporting and analytics.

## Data Architecture

The data warehouse follows the Medallion Architecture, consisting of three layers:

### 1. Bronze Layer — Raw Data
- Stores raw data from CRM and ERP source systems.
- Ingests data from six CSV files into SQL Server.
- Uses BULK INSERT for data ingestion.
- Implements stored procedures and error handling.
- Follows a full-load data ingestion strategy.

### 2. Silver Layer — Cleaned and Transformed Data
- Performs data cleansing, standardization, and normalization.
- Removes duplicate customer records and handles missing values.
- Corrects inconsistent data formats and sales values.
- Implements data transformation using SQL functions.
- Prepares structured and refined data for the Gold layer.

### 3. Gold Layer — Business-Ready Data
- Integrates transformed data from the Silver layer.
- Implements dimensional modeling using a Star Schema.
- Creates fact and dimension views.
- Generates surrogate keys to establish logical relationships.
- Provides business-ready data for reporting and analytics.

## Project Objectives

- Build a structured data warehouse using SQL Server.
- Integrate data from CRM and ERP source systems.
- Develop reusable ETL pipelines using stored procedures.
- Improve data quality through cleansing and transformation.
- Design a Star Schema for analytical workloads.
- Enable data-driven business decision-making.

## Data Modeling

The Gold layer consists of the following views:

| View | Type | Description |
|---|---|---|
| gold.dim_customers | Dimension | Customer information and demographics |
| gold.dim_products | Dimension | Product details, categories, and costs |
| gold.fact_sales | Fact | Sales transactions, quantities, prices, and dates |

## Tools and Technologies

- Microsoft SQL Server (MSSQL)
- SQL / T-SQL
- Visual Studio Code
- Docker
- CSV Files
- Git and GitHub
- Medallion Architecture
- ETL Pipelines
- Dimensional Modeling

## SQL Concepts Implemented

- Data Definition Language (DDL)
- Data Manipulation Language (DML)
- Stored Procedures
- SQL Views
- Window Functions
- Joins and Subqueries
- CASE Statements
- Data Type Conversion
- String and Date Functions
- NULL Handling
- TRY-CATCH Error Handling
- Surrogate Keys

## Project Workflow

CRM & ERP Source Systems
        ↓
CSV Files
        ↓
Bronze Layer (Data Ingestion)
        ↓
Silver Layer (Data Transformation)
        ↓
Gold Layer (Data Modeling)
        ↓
Reporting and Analytics

## Key Learnings

Through this project, I gained practical experience in building a SQL-based data warehouse, developing ETL pipelines, integrating multiple data sources, performing data quality transformations, and designing dimensional data models for business intelligence and analytics.




## Acknowledgements

This project was developed as a hands-on learning project inspired by the Data Warehouse project tutorial by Data with Baraa.


GitHub: https://github.com/Mayank-Gaur-2005
