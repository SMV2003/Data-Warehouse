/*
Purpose:
  Initialize the PostgreSQL environment for the DataWarehouse project.
  This script performs the following actions:
    1. Drops the existing "DataWarehouse" database if it exists.
    2. Creates a fresh "DataWarehouse" database with UTF-8 encoding and
       standard locale settings.
    3. Connects to the newly created database.
    4. Creates the three schemas used in the Medallion Architecture:
       - bronze (raw/staging data)
       - silver (cleaned/processed data)
       - gold (aggregated/analytical data)

Usage:
  Run this script using psql or include it in Docker's
  docker-entrypoint-initdb.d/ folder for automatic initialization.

===============================================================================
*/
-- Drop the database if it already exists
DROP DATABASE IF EXISTS "DataWarehouse";

-- Create the database again
CREATE DATABASE "DataWarehouse"
    WITH 
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'en_US.UTF-8'
    LC_CTYPE = 'en_US.UTF-8'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1;

\c "DataWarehouse"

-- Create schemas for Medallion Architecture
CREATE SCHEMA bronze;
CREATE SCHEMA silver;
CREATE SCHEMA gold;