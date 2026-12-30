/*
==================================================================
Create Database and Schemas
==================================================================

Script Purpose :
This script creates a new database named 'DataWarehouse' after checking if it already exists. 
If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas
within the database: 'bronze', 'silver','gold'

WARNING:
Running this script will drop the entire 'DataWarehouse' database if it exists.
All data in the database will be permanently deleted. Proceed with caution 
and ensure you have proper backups running the script
*/



-- Create database 'DataWarehouse';
use master;

GO

-- Drop and recreate the 'DataWarehouse' databse 

IF EXISTS (SELECT 1 FROM SYS.DATABASES WHERE NAME = 'DATAWAREHOUSE')
BEGIN 
	ALTER DATABASE DATAWAREHOUSE SET SINGLE_USER  WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DATAWAREHOUSE;
END;

GO 

-- Create the 'DataWarehouse' database
create database DataWarehouse;

GO

Use DataWarehouse;

-- Create the  database schema layers

create schema bronze;

GO

CREATE SCHEMA SILVER;

GO

CREATE SCHEMA GOLD;

GO
