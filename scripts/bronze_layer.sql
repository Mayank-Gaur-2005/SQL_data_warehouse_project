-- data warehouse
/* A subject-oriented, integreted, time-variant, and non-volatile
collection of data in support of management's decision-making process.

Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files. 
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.
*/

-- Create Datebase 'DataWarehouse'

use master;

create DATABASE DataWarehouse;

use DataWarehouse;


create SCHEMA bronze;

create SCHEMA silver;
go
create SCHEMA gold;
go  ---completely separate batches when working with multiple SQL statements.



--- creating the table
--- inserting the data from csv files

CREATE OR ALTER PROCEDURE bronze.load_bronze AS   --- creating a Stored Procedure
BEGIN
	BEGIN TRY   -- Handling the errors

        IF OBJECT_ID('bronze.crm_cust_info' , 'U') IS NOT NULL
            Drop table bronze.crm_cust_info
        create table bronze.crm_cust_info(
            cst_id int,
            cst_key NVARCHAR(50),
            cst_firstname nvarchar(50),
            cst_lastname nvarchar(50),
            cst_marital_status nvarchar(50),
            cst_gndr nvarchar(50),
            cst_create_date DATE

        )

        IF OBJECT_ID('bronze.crm_prd_info' , 'U') IS NOT NULL
            Drop table bronze.crm_prd_info
        create table bronze.crm_prd_info(
            prd_id int,
            prd_key NVARCHAR(50),
            prd_nm nvarchar(50),
            prd_cost nvarchar(50),
            prd_line nvarchar(50),
            prd_start_dt DATE,
            prd_end_dt DATE


        )

        IF OBJECT_ID('bronze.crm_sales_details' , 'U') IS NOT NULL
            Drop table bronze.crm_sales_details
        create table bronze.crm_sales_details(
            sls_ord_num  NVARCHAR(50),
            sls_prd_key  NVARCHAR(50),
            sls_cust_id  INT,
            sls_order_dt VARCHAR(50),
            sls_ship_dt  VARCHAR(50),
            sls_due_dt   VARCHAR(50),
            sls_sales    INT,
            sls_quantity INT,
            sls_price    INT

        )


        IF OBJECT_ID('bronze.erp_cust_az12' , 'U') IS NOT NULL
            Drop table bronze.erp_cust_az12
        create table bronze.erp_cust_az12(
            cid nvarchar(50),
            bdate DATE,
            gen nvarchar(50)
        )

        IF OBJECT_ID('bronze.erp_loc_a101' , 'U') IS NOT NULL
            Drop table bronze.erp_loc_a101
        create table bronze.erp_loc_a101(
            cid NVARCHAR(50),
            cntry nvarchar(50)
        )


        IF OBJECT_ID('bronze.erp_px_cat_g1v2' , 'U') IS NOT NULL
            Drop table bronze.erp_px_cat_g1v2
        create table bronze.erp_px_cat_g1v2(
            id NVARCHAR(50),
            cat nvarchar(50),
            subcat nvarchar(50),
            maintenance nvarchar(50)
        )


        -- sql load query
        -- bulk insert

            TRUNCATE TABLE [bronze].[crm_cust_info];
            BULK INSERT [bronze].[crm_cust_info]
            from '/var/opt/mssql/datasets/source_crm/cust_info.csv'
            with (
                FIRSTROW = 2,
                FIELDTERMINATOR = ',',
                TABLOCK
            );

            -- select * from [bronze].[crm_cust_info]
            -- select count(*) from [bronze].[crm_cust_info]


            TRUNCATE TABLE [bronze].[crm_prd_info];
            BULK INSERT [bronze].[crm_prd_info]
            from '/var/opt/mssql/datasets/source_crm/prd_info.csv'
            with (
                FIRSTROW = 2,
                FIELDTERMINATOR = ',',
                TABLOCK
            );


            TRUNCATE TABLE [bronze].[crm_sales_details];
            BULK INSERT [bronze].[crm_sales_details]
            from '/var/opt/mssql/datasets/source_crm/sales_details.csv'
            with (
                FIRSTROW = 2,
                FIELDTERMINATOR = ',',
                TABLOCK
            );


            TRUNCATE TABLE [bronze].[erp_cust_az12];
            BULK INSERT [bronze].[erp_cust_az12]
            from '/var/opt/mssql/datasets/source_erp/CUST_AZ12.csv'
            with (
                FIRSTROW = 2,
                FIELDTERMINATOR = ',',
                TABLOCK
            );


            TRUNCATE TABLE [bronze].[erp_loc_a101];
            BULK INSERT [bronze].[erp_loc_a101]
            from '/var/opt/mssql/datasets/source_erp/LOC_A101.csv'
            with (
                FIRSTROW = 2,
                FIELDTERMINATOR = ',',
                TABLOCK
            );


            TRUNCATE TABLE [bronze].[erp_px_cat_g1v2];
            BULK INSERT [bronze].[erp_px_cat_g1v2]
            from '/var/opt/mssql/datasets/source_erp/PX_CAT_G1V2.csv'
            with (
                FIRSTROW = 2,
                FIELDTERMINATOR = ',',
                TABLOCK
            );
	END TRY
	BEGIN CATCH
		PRINT '=========================================='
		PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER'
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Message' + CAST (ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Message' + CAST (ERROR_STATE() AS NVARCHAR);

    END CATCH
END


EXEC [bronze].[load_bronze]