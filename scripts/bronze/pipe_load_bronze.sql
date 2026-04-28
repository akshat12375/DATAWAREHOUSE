


use database datawarehouse;
use schema bronze;

CREATE OR REPLACE PROCEDURE etl_bronze()
RETURNS STRING
LANGUAGE SQL
AS
$$
BEGIN
    -- CRM Customer Info
    EXECUTE IMMEDIATE 'TRUNCATE TABLE datawarehouse.bronze.crm_cust_info';
    EXECUTE IMMEDIATE 'COPY INTO datawarehouse.bronze.crm_cust_info 
                       FROM @input_data/cust_info.csv 
                       FILE_FORMAT = (FORMAT_NAME = my_csv_format)';

    -- CRM Product Info
    EXECUTE IMMEDIATE 'TRUNCATE TABLE datawarehouse.bronze.crm_prd_info';
    EXECUTE IMMEDIATE 'COPY INTO datawarehouse.bronze.crm_prd_info 
                       FROM @input_data/prd_info.csv 
                       FILE_FORMAT = (FORMAT_NAME = my_csv_format)';

    -- CRM Sales Details
    EXECUTE IMMEDIATE 'TRUNCATE TABLE datawarehouse.bronze.crm_sales_details';
    EXECUTE IMMEDIATE 'COPY INTO datawarehouse.bronze.crm_sales_details 
                       FROM @input_data/sales_details.csv 
                       FILE_FORMAT = (FORMAT_NAME = my_csv_format)';

    -- ERP Location
    EXECUTE IMMEDIATE 'TRUNCATE TABLE datawarehouse.bronze.erp_loc_a101';
    EXECUTE IMMEDIATE 'COPY INTO datawarehouse.bronze.erp_loc_a101 
                       FROM @input_data/loc_a101.csv 
                       FILE_FORMAT = (FORMAT_NAME = my_csv_format)';

    -- ERP Customer
    EXECUTE IMMEDIATE 'TRUNCATE TABLE datawarehouse.bronze.erp_cust_az12';
    EXECUTE IMMEDIATE 'COPY INTO datawarehouse.bronze.erp_cust_az12 
                       FROM @input_data/cust_az12.csv 
                       FILE_FORMAT = (FORMAT_NAME = my_csv_format)';

    -- ERP Product Category
    EXECUTE IMMEDIATE 'TRUNCATE TABLE datawarehouse.bronze.erp_px_cat_g1v2';
    EXECUTE IMMEDIATE 'COPY INTO datawarehouse.bronze.erp_px_cat_g1v2 
                       FROM @input_data/px_cat_g1v2.csv 
                       FILE_FORMAT = (FORMAT_NAME = my_csv_format)';

    RETURN 'All tables truncated and data loaded successfully';
END;
$$;


list @input_data;

call etl_bronze();