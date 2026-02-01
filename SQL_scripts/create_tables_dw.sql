-- Create database 
CREATE DATABASE shopping;
 
-- Create schema
CREATE SCHEMA shopping_rents;

-- Create tables
CREATE TABLE shopping_rents.dim_address
(
    address_ID SERIAL PRIMARY KEY,
    address VARCHAR(255) NOT NULL,
    zip VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE shopping_rents.dim_shopping
(
    shopping_ID SERIAL PRIMARY KEY,
    shopping_name VARCHAR(50) NOT NULL,
    address_ID INT NOT NULL REFERENCES shopping_rents.dim_address(address_ID)
);
 
CREATE TABLE shopping_rents.dim_customer
(
    customer_ID SERIAL PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    contact VARCHAR(20) NOT NULL,
    vat VARCHAR(20) NOT NULL,
    address_ID INT NOT NULL REFERENCES shopping_rents.dim_address(address_ID)
);
 
CREATE TABLE shopping_rents.dim_date
(
    date_ID SERIAL PRIMARY KEY,
    date_num DATE NOT NULL
);

CREATE TABLE shopping_rents.dim_shop
(
    shop_ID SERIAL PRIMARY KEY,
    shop_number VARCHAR(10),
    shop_type VARCHAR(10),
    shop_sqm DOUBLE PRECISION
);
 
CREATE TABLE shopping_rents.dim_contract
(
    contract_ID SERIAL PRIMARY KEY,
    rent DOUBLE PRECISION,
    contract_start_date DATE NOT NULL,
    contract_end_date DATE NOT NULL,
    contract_number VARCHAR(50) NOT NULL
);
 
CREATE TABLE shopping_rents.fact_rents
(
    rent_ID SERIAL PRIMARY KEY,
    contract_ID INT REFERENCES shopping_rents.dim_contract(contract_ID),
    shop_ID INT REFERENCES shopping_rents.dim_shop(shop_ID),
    customer_ID INT REFERENCES shopping_rents.dim_customer(customer_ID),
    shopping_ID INT REFERENCES shopping_rents.dim_shopping(shopping_ID),
    date_ID INT REFERENCES shopping_rents.dim_date(date_ID),
    rented_sqm DOUBLE PRECISION,
    rent_due DOUBLE PRECISION,
    utility_costs DOUBLE PRECISION,
    total_due DOUBLE PRECISION,
    rent_paid BOOLEAN
);

--Alter table
ALTER TABLE shopping_rents.dim_shopping ALTER COLUMN shopping_name TYPE varchar(300);

-- Add data to date table
INSERT INTO shopping_rents.dim_date (date_num)
SELECT '2022-01-01'::DATE + SEQUENCE.DAY AS date_num
FROM GENERATE_SERIES(0, 29219) AS SEQUENCE (DAY)
GROUP BY SEQUENCE.day
order by date_num;


