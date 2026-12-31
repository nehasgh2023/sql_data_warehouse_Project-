

/*
====================================================================================
Stored Procedure: Load Bronze Layer(Source -> Bronze)
====================================================================================

Script Purpose:
This stored procedure loads data into the 'bronze' schema from externals csv files.
It performs the following actions:
- Truncated the bronze tables loading data
- Uses the 'BULK INSERT' command to load data from CSV files to bronze tables.

Parameters:
None
This stored procedure does not acceot any parameters or return any values.

Usage Example:
execute bronze.load_bronze;
===================================================================================

*/

create or alter procedure bronze.load_bronze as 
Begin
	declare @start_time DATETIME, @end_time DATETIME ,@batch_start_time Datetime, @batch_end_time datetime;
	Begin Try 
		print '==========================================================';
		print'Loading Bronze Layer';
		print '==========================================================';

		print'-----------------------------------------------------------';
		print'Loading CRM Tables';
		print'-----------------------------------------------------------';

		set @start_time = GETDATE();
		Print'>> Truncating Table: bronze.crm_cust_info';
		truncate table bronze.crm_cust_info;  

		Print'>> Inserting Data Into: bronze.crm_cust_info';
		bulk insert bronze.crm_cust_info
		from 'C:\Users\User\Desktop\DW_project\source_crm\cust_info.csv'
		with (
		firstrow = 2,
		fieldterminator = ',',
		tablock
		);
		set @end_time = GETDATE();
		print'>> Load Duration: '+ cast(Datediff( second,@start_time,@end_time) as nvarchar) + 'seconds';
		print'>>------------------';

		set @start_time = GETDATE();
		Print'>> Truncating Table: bronze.crm_prd_info';
		truncate table bronze.crm_prd_info; 
	
		Print'>> Inserting Data Into: bronze.crm_prd_info';
		bulk insert bronze.crm_prd_info
		from 'C:\Users\User\Desktop\DW_project\source_crm\prd_info.csv'
		with (
		firstrow = 2,
		fieldterminator = ',',
		tablock
		);
		set @end_time = GETDATE();
		print'>> Load Duration: '+ cast(Datediff( second,@start_time,@end_time) as nvarchar) + 'seconds';
		print'>>------------------';

		set @start_time = GETDATE();
		Print'>> Truncating Table: bronze.crm_sales_details';
		truncate table bronze.crm_sales_details;  

		Print'>> Inserting Data Into: bronze.crm_sales_details';
		bulk insert bronze.crm_sales_details
		from 'C:\Users\User\Desktop\DW_project\source_crm\sales_details.csv'
		with (
		firstrow = 2,
		fieldterminator = ',',
		tablock
		);
		set @end_time = GETDATE();
		print'>> Load Duration: '+ cast(Datediff( second,@start_time,@end_time) as nvarchar) + 'seconds';
		print'>>------------------';

		print'-----------------------------------------------------------';
		print'Loading ERP Tables';
		print'-----------------------------------------------------------';

		set @start_time = GETDATE();
		Print'>> Truncating Table: bronze.erp_cust_az12';
		truncate table bronze.erp_cust_az12;  

		Print'>> Inserting Data Into: bronze.crm_sales_details';
		bulk insert bronze.erp_cust_az12
		from 'C:\Users\User\Desktop\DW_project\source_erp\cust_az12.csv'
		with (
		firstrow = 2,
		fieldterminator = ',',
		tablock
		);
		set @end_time = GETDATE();
		print'>> Load Duration: '+ cast(Datediff( second,@start_time,@end_time) as nvarchar) + 'seconds';
		print'>>------------------';

		set @start_time = GETDATE();
		Print'>> Truncating Table: bronze.erp_loc_a101';
		truncate table bronze.erp_loc_a101; 

		Print'>> Inserting Data Into: bronze.crm_sales_details';
		bulk insert bronze.erp_loc_a101
		from 'C:\Users\User\Desktop\DW_project\source_erp\loc_a101.csv'
		with (
		firstrow = 2,
		fieldterminator = ',',
		tablock
		);
		set @end_time = GETDATE();
		print'>> Load Duration: '+ cast(Datediff( second,@start_time,@end_time) as nvarchar) + 'seconds';
		print'>>------------------';

		set @start_time = GETDATE();
		Print'>> Truncating Table: bronze.erp_px_cat_g1v2';
		truncate table bronze.erp_px_cat_g1v2; 
	
		Print'>> Inserting Data Into: bronze.erp_px_cat_g1v2';
		bulk insert bronze.erp_px_cat_g1v2
		from 'C:\Users\User\Desktop\DW_project\source_erp\px_cat_g1v2.csv'
		with (
		firstrow = 2,
		fieldterminator = ',',
		tablock
		);
		set @end_time = GETDATE();
		print'>> Load Duration: '+ cast(Datediff( second,@start_time,@end_time) as nvarchar) + 'seconds';
		print'>>------------------';

		set @batch_end_time = GETDATE();
		print'================================================================='
		print'Loading Bronze Layer is Completed';
		Print' - Total Load Duration' + cast(datediff(second, @batch_start_time, @batch_end_time) as nvarchar) + 'seconds';  
		print'================================================================='

	End Try
		Begin Catch
			Print '===========================================================';
			Print 'ERROR OCCURED DURING LOADNG BRONZE LAYER';
			Print 'Error Message' + Error_Message();
			Print 'Error Message' + Cast (Error_Number() as nvarchar);
			Print 'Error Message' + Cast (Error_state() as nvarchar);
			Print '===========================================================';
		End Catch 
End
