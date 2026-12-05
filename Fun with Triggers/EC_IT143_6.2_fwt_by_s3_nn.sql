/*********************************************************************************************
Script:   EC_IT143_6.2_fwt_by_s3_nn.sql
Purpose:  Step 3 - Research and test a solution
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

-- Research:
--   https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-name-transact-sql
--   https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql
-- What I learned: SUSER_NAME() returns the login name of the current user.

USE [EC_IT143_DA database];
GO
IF COL_LENGTH('dbo.t_w3_schools_customers', 'last_modified_by') IS NULL
    ALTER TABLE dbo.t_w3_schools_customers ADD last_modified_by VARCHAR(128) NULL;
GO

-- What does SQL Server say about the current user?
SELECT SUSER_NAME() AS suser_name_value, SUSER_SNAME() AS suser_sname_value, ORIGINAL_LOGIN() AS original_login_value;
GO
