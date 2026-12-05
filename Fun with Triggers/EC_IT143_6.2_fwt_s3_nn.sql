/*********************************************************************************************
Script:   EC_IT143_6.2_fwt_s3_nn.sql
Purpose:  Step 3 - Research and test a solution
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

-- Research:
--   https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql
--   https://learn.microsoft.com/en-us/sql/relational-databases/tables/add-columns-to-a-table-database-engine
--   https://learn.microsoft.com/en-us/sql/t-sql/functions/getdate-transact-sql

-- What I learned:
--   ALTER TABLE ... ADD creates the new column.
--   Inside a trigger, the "inserted" table holds the rows that were just updated.
--   GETDATE() returns the current date and time.

USE [EC_IT143_DA database];
GO
IF COL_LENGTH('dbo.t_w3_schools_customers', 'last_modified') IS NULL
    ALTER TABLE dbo.t_w3_schools_customers ADD last_modified DATETIME NULL;
GO

-- Manual test of the idea the trigger will automate:
UPDATE dbo.t_w3_schools_customers
SET    last_modified = GETDATE()
WHERE  CustomerID = 1;

SELECT CustomerID, ContactName, last_modified
FROM   dbo.t_w3_schools_customers
WHERE  CustomerID = 1;
GO

