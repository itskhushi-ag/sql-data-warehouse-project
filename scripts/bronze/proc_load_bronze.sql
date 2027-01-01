/*
Stored Procedure: Load Bronze Layer (Source -> Bronze)

Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the BULK INSERT command to load data from csv files to bronze tables.

Parameters:
    None.
    This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/


USE DataWarehouse;
GO
--FULL LOAD SCRIPTS FOR BRONZE LAYER TABLES

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME,@end_time DATETIME,@batch_start_time DATETIME,@batch_end_time DATETIME;
	BEGIN TRY
		
		PRINT('===================================================================');
		PRINT('Loading Bronze Layer!!');
		PRINT('===================================================================');
		
		SET @batch_start_time=GETDATE();
		--CRM-->cust_info file
		PRINT('-------------------------------------------------------------------');
		PRINT('LOADING CRM TABLES');
		PRINT('-------------------------------------------------------------------');
	
		--truncate the table to reset it as an emty table
		SET @start_time=GETDATE();
		PRINT('>> Truncating Table: bronze.crm_cust_info');
		TRUNCATE TABLE bronze.crm_cust_info;

		--bulk insertion in crm cust_info table
		PRINT('>> Inserting Data Into: bronze.crm_cust_info')
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\user\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR=',',
			TABLOCK
		);
		SET @end_time=GETDATE();
		PRINT('>> LOAD DURATION:'+ CAST(DATEDIFF(second,@start_time,@end_time)AS NVARCHAR)+' seconds !!');

		--now check quality by analyzing the table data
		SELECT * FROM bronze.crm_cust_info;
		SELECT COUNT(*) FROM bronze.crm_cust_info;

		---------------------------------------------------------------------------------------------------------

		--CRM-->prd_info file

		--truncate the table to reset it as an emty table
		SET @start_time=GETDATE();
		PRINT('>> Truncating Table: bronze.crm_prd_info');
		TRUNCATE TABLE bronze.crm_prd_info;

		--bulk insertion in crm prd_info table
		PRINT('>> Inserting Data Into: bronze.crm_prd_info')
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\user\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR=',',
			TABLOCK
		);
		SET @end_time=GETDATE();
		PRINT('>> LOAD DURATION:'+ CAST(DATEDIFF(second,@start_time,@end_time)AS NVARCHAR)+' seconds !!');

		--now check quality by analyzing the table data
		SELECT * FROM bronze.crm_prd_info;
		SELECT COUNT(*) FROM bronze.crm_prd_info;

		--------------------------------------------------------------------------------------------------------------

		--CRM-->sales_details file

		--truncate the table to reset it as an emty table
		SET @start_time=GETDATE();
		PRINT('>> Truncating Table: bronze.crm_sales_details');
		TRUNCATE TABLE bronze.crm_sales_details;

		--bulk insertion in crm sales_details table
		PRINT('>> Inserting Data Into: bronze.crm_sales_details')
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\user\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR=',',
			TABLOCK
		);
		SET @end_time=GETDATE();
		PRINT('>> LOAD DURATION:'+ CAST(DATEDIFF(second,@start_time,@end_time)AS NVARCHAR)+' seconds !!');

		--now check quality by analyzing the table data
		SELECT * FROM bronze.crm_sales_details;
		SELECT COUNT(*) FROM bronze.crm_sales_details;

		----------------------------------------------------------------------------------------

		--ERP-->cust_az12 file
		PRINT('-------------------------------------------------------------------');
		PRINT('LOADING ERP TABLES');
		PRINT('-------------------------------------------------------------------');

		--truncate the table to reset it as an emty table
		SET @start_time=GETDATE();
		PRINT('>> Truncating Table: bronze.erp_cust_az12');
		TRUNCATE TABLE bronze.erp_cust_az12;

		--bulk insertion in erp cust_az12 table
		PRINT('>> Inserting Data Into: bronze.erp_cust_az12')
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Users\user\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR=',',
			TABLOCK
		);
		SET @end_time=GETDATE();
		PRINT('>> LOAD DURATION:'+ CAST(DATEDIFF(second,@start_time,@end_time)AS NVARCHAR)+' seconds !!');

		--now check quality by analyzing the table data
		SELECT * FROM bronze.erp_cust_az12;
		SELECT COUNT(*) FROM bronze.erp_cust_az12;

		--------------------------------------------------------------------------------------------------------------------------

		--ERP-->loc_a101 file

		--truncate the table to reset it as an emty table
		SET @start_time=GETDATE();
		PRINT('>> Truncating Table: bronze.erp_loc_a101');
		TRUNCATE TABLE bronze.erp_loc_a101;

		--bulk insertion in crm loc_a101 table
		PRINT('>> Inserting Data Into: bronze.erp_loc_a101')
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\user\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR=',',
			TABLOCK
		);
		SET @end_time=GETDATE();
		PRINT('>> LOAD DURATION:'+ CAST(DATEDIFF(second,@start_time,@end_time)AS NVARCHAR)+' seconds !!');

		--now check quality by analyzing the table data
		SELECT * FROM bronze.erp_loc_a101;
		SELECT COUNT(*) FROM bronze.erp_loc_a101;

		-------------------------------------------------------------------------------------------------------------

		--ERP-->px_cat_g1v2 file

		--truncate the table to reset it as an emty table
		SET @start_time=GETDATE();
		PRINT('>> Truncating Table: bronze.erp_px_cat_g1v2');
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;

		--bulk insertion in erp px_cat_g1v2 table
		PRINT('>> Inserting Data Into: bronze.erp_px_cat_g1v2')
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\user\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR=',',
			TABLOCK
		);
		SET @end_time=GETDATE();
		PRINT('>> LOAD DURATION:'+ CAST(DATEDIFF(second,@start_time,@end_time)AS NVARCHAR)+' seconds !!');

		--now check quality by analyzing the table data
		SELECT * FROM bronze.erp_px_cat_g1v2;
		SELECT COUNT(*) FROM bronze.erp_px_cat_g1v2;

		---------------------------------------------------------------------------------------------------------------------------------
		SET @batch_end_time=GETDATE();

		PRINT('==========================================================================================================================================');
		PRINT('Loading Bronze Layer is completed!!!!');
		PRINT('>> TOTAL LOAD DURATION OF THE WHOLE BATCH OF BRONZE LAYER IS:'+CAST(DATEDIFF(second,@batch_start_time,@batch_end_time)AS NVARCHAR)+' seconds!!');
		PRINT('==========================================================================================================================================');
	END TRY

	BEGIN CATCH
			PRINT('===================================================================================');
			PRINT('AN ERROR OCCURED DURING LOADING THE BRONZE LAYER!!');
			PRINT('ERROR_MESSAGE'+ERROR_MESSAGE());
			PRINT('ERROR NUMBER'+ CAST(ERROR_NUMBER() AS NVARCHAR));
			PRINT('ERROR STATE'+CAST(ERROR_STATE() AS NVARCHAR));
			PRINT('===================================================================================');
	END CATCH
END

GO

EXEC bronze.load_bronze;
