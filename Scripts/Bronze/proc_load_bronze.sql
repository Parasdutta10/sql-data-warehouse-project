/*
===============================================================================
Stored Procedure: bronze.load_bronze
Purpose:
    Loads raw data from CRM and ERP CSV files into their respective
    Bronze Layer tables using BULK INSERT.

Operations:
    1. Truncates existing Bronze table data.
    2. Loads data from six CRM and ERP CSV files using 'BULK INSERT' command.
    3. Tracks and displays data loading duration.
    4. Handles errors using TRY...CATCH.

Parameters:
None

Execution:
    EXEC bronze.load_bronze;
===============================================================================
*/

Create  or alter Procedure bronze.load_bronze as
Begin
  DECLARE @Start_time DATETIME , @end_time DATETIME,@batch_startTime DATETIME,@batch_endTime DATETIME;
Begin try
                Print '============================================================';
                Print 'Loading Bronze Layer';
                Print '============================================================';
   
                Print '------------------------------------------------------------';
                Print 'Loading CRM Tables';
                Print '------------------------------------------------------------';
        
               SET @Start_time = GETDATE();
               SET @batch_startTime = GETDATE();
           
                truncate table bronze.crm_cust_info

                bulk insert  bronze.crm_cust_info 
                from 'C:\Users\hp\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
                with (
                      firstrow =2,
                      fieldterminator=',',
                      tablock
                      );
                SET @end_time = GETDATE();
                Print'>> Load Duration :'+ CAST(DATEDIFF(Second,@Start_time,@end_time) AS nvarchar) + 'seconds';
                SET @Start_time = GETDATE();
                truncate table bronze.crm_prd_info
                bulk insert  bronze.crm_prd_info
                from 'C:\Users\hp\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
                with (
                      firstrow =2,
                      fieldterminator=',',
                      tablock
                      );


 
                truncate table bronze.crm_sales_details 
                bulk insert  bronze.crm_sales_details
                from 'C:\Users\hp\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
                with (
                      firstrow =2,
                      fieldterminator=',',
                      tablock
                      );
               Print '------------------------------------------------------------';
               Print 'Loading ERP Tables';
               Print '------------------------------------------------------------';


                truncate table bronze.erp_cust_az12
                bulk insert  bronze.erp_cust_az12
                from 'C:\Users\hp\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
                with (
                      firstrow =2,
                      fieldterminator=',',
                      tablock
                      );

                truncate table bronze.erp_loc_a101
                bulk insert  bronze.erp_loc_a101
                from 'C:\Users\hp\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
                with (
                      firstrow =2,
                      fieldterminator=',',
                      tablock
                      );


                truncate table bronze.erp_px_cat_g1v2
                bulk insert  bronze.erp_px_cat_g1v2
                from 'C:\Users\hp\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
                with (
                      firstrow =2,
                      fieldterminator=',',
                      tablock
                      );
                      SET @batch_endTime=GETDATE();
                      print'>>BRONZE Data Load Duration:'+ Cast(DATEDIFF(second,@batch_startTime,@batch_endTime) as nvarchar)+'seconds';
          END TRY
          BEGIN CATCH 
            PRINT'===========================';
            PRINT'ERROR OCCURED DURING LOADING BROMZE LAYER';
            PRINT'ERROR MESSAGE' + ERROR_MESSAGE();
            PRINT'ERROR MESSAGE' + CAST( ERROR_NUMBER() AS NVARCHAR);
            PRINT'ERROR MESSAGE' + CAST( ERROR_STATE() AS NVARCHAR);
            PRINT'===========================';


      END CATCH
END
