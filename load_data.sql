-- use the database
USE sql_project_db;

-- load data csv file into the table
LOAD DATA LOCAL INFILE 'data/real_estate_sales.csv'
INTO TABLE real_estate_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    serial_number,
    list_year,
    @date_recorded,
    town,
    address,
    assessed_value,
    sale_amount,
    sales_ratio,
    property_type,
    residential_type,
    non_use_code,
    assessor_remarks,
    opm_remarks,
    location
)
SET date_recorded = STR_TO_DATE(@date_recorded, '%m/%d/%Y');