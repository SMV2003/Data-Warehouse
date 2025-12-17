CREATE OR REPLACE PROCEDURE bronze.load_bronze()
LANGUAGE plpgsql
AS $$
DECLARE
    start_time      TIMESTAMP;
    end_time        TIMESTAMP;
    batch_start     TIMESTAMP;
    batch_end       TIMESTAMP;
BEGIN
    batch_start := now();
    RAISE NOTICE '================================================';
    RAISE NOTICE 'Loading Bronze Layer';
    RAISE NOTICE '================================================';

    ---------------------------------------------------------------------
    -- CRM LOAD
    ---------------------------------------------------------------------
    RAISE NOTICE '------------------------------------------------';
    RAISE NOTICE 'Loading CRM Tables';
    RAISE NOTICE '------------------------------------------------';

    -- crm_cust_info
    start_time := now();
    RAISE NOTICE '>> Truncating: bronze.crm_cust_info';
    TRUNCATE TABLE bronze.crm_cust_info;

    RAISE NOTICE '>> Loading CRM: cust_info.csv';
    COPY bronze.crm_cust_info
    FROM 'D:/E Drive/Data Engg/sql-data-warehouse-project/datasets/source_crm/cust_info.csv'
    DELIMITER ','
    CSV
    HEADER;

    end_time := now();
    RAISE NOTICE '>> Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));
    RAISE NOTICE '>> -------------';


    -- crm_prd_info
    start_time := now();
    RAISE NOTICE '>> Truncating: bronze.crm_prd_info';
    TRUNCATE TABLE bronze.crm_prd_info;

    RAISE NOTICE '>> Loading CRM: prd_info.csv';
    COPY bronze.crm_prd_info
    FROM 'D:/E Drive/Data Engg/sql-data-warehouse-project/datasets/source_crm/prd_info.csv'
    DELIMITER ','
    CSV
    HEADER;

    end_time := now();
    RAISE NOTICE '>> Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));
    RAISE NOTICE '>> -------------';


    -- crm_sales_details
    start_time := now();
    RAISE NOTICE '>> Truncating: bronze.crm_sales_details';
    TRUNCATE TABLE bronze.crm_sales_details;

    RAISE NOTICE '>> Loading CRM: sales_details.csv';
    COPY bronze.crm_sales_details
    FROM 'D:/E Drive/Data Engg/sql-data-warehouse-project/datasets/source_crm/sales_details.csv'
    DELIMITER ','
    CSV
    HEADER;

    end_time := now();
    RAISE NOTICE '>> Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));
    RAISE NOTICE '>> -------------';


    ---------------------------------------------------------------------
    -- ERP LOAD
    ---------------------------------------------------------------------
    RAISE NOTICE '------------------------------------------------';
    RAISE NOTICE 'Loading ERP Tables';
    RAISE NOTICE '------------------------------------------------';

    -- erp_loc_a101
    start_time := now();
    RAISE NOTICE '>> Truncating: bronze.erp_loc_a101';
    TRUNCATE TABLE bronze.erp_loc_a101;

    RAISE NOTICE '>> Loading ERP: loc_a101.csv';
    COPY bronze.erp_loc_a101
    FROM 'D:/E Drive/Data Engg/sql-data-warehouse-project/datasets/source_erp/loc_a101.csv'
    DELIMITER ','
    CSV
    HEADER;

    end_time := now();
    RAISE NOTICE '>> Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));
    RAISE NOTICE '>> -------------';


    -- erp_cust_az12
    start_time := now();
    RAISE NOTICE '>> Truncating: bronze.erp_cust_az12';
    TRUNCATE TABLE bronze.erp_cust_az12;

    RAISE NOTICE '>> Loading ERP: cust_az12.csv';
    COPY bronze.erp_cust_az12
    FROM 'D:/E Drive/Data Engg/sql-data-warehouse-project/datasets/source_erp/cust_az12.csv'
    DELIMITER ','
    CSV
    HEADER;

    end_time := now();
    RAISE NOTICE '>> Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));
    RAISE NOTICE '>> -------------';


    -- erp_px_cat_g1v2
    start_time := now();
    RAISE NOTICE '>> Truncating: bronze.erp_px_cat_g1v2';
    TRUNCATE TABLE bronze.erp_px_cat_g1v2;

    RAISE NOTICE '>> Loading ERP: px_cat_g1v2.csv';
    COPY bronze.erp_px_cat_g1v2
    FROM 'D:/E Drive/Data Engg/sql-data-warehouse-project/datasets/source_erp/px_cat_g1v2.csv'
    DELIMITER ','
    CSV
    HEADER;

    end_time := now();
    RAISE NOTICE '>> Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));
    RAISE NOTICE '>> -------------';

    ---------------------------------------------------------------------
    -- SUMMARY
    ---------------------------------------------------------------------
    batch_end := now();
    RAISE NOTICE '==========================================';
    RAISE NOTICE 'Loading Bronze Layer Completed';
    RAISE NOTICE '  - Total Load Duration: % seconds', EXTRACT(EPOCH FROM (batch_end - batch_start));
    RAISE NOTICE '==========================================';

EXCEPTION WHEN OTHERS THEN
    RAISE NOTICE '==========================================';
    RAISE NOTICE 'ERROR OCCURRED DURING LOADING BRONZE LAYER';
    RAISE NOTICE 'Message: %', SQLERRM;
    RAISE NOTICE '==========================================';
END;
$$;
