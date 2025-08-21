-- setup.sql file
-- Create the database
CREATE DATABASE IF NOT EXISTS sql_project_db;

-- USE the database
USE sql_project_db;

-- Create tables
CREATE TABLE real_estate_sales (
    serial_number INT PRIMARY KEY,
    list_year INT,
    date_recorded DATE,
    town VARCHAR(100),
    address VARCHAR(255),
    assessed_value DECIMAL(15, 2),
    sale_amount DECIMAL(15, 2),
    sales_ratio DECIMAL(12, 9),
    property_type VARCHAR(50),
    residential_type VARCHAR(50),
    non_use_code VARCHAR(50),
    assessor_remarks TEXT,
    opm_remarks TEXT,
    location VARCHAR(255)
);

--always run this query to see your results
SELECT * FROM real_estate_sales;

-- for when you need to drop the table & start over
DROP TABLE IF EXISTS real_estate_sales;