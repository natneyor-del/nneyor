/*********************************************************************************************
Script:   EC_IT143_6.2_fwf_s3_nn.sql
Purpose:  Step 3 - Ad hoc SQL query for the first name
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

USE [EC_IT143_DA database];
GO
SELECT  CustomerID,
        ContactName,
        SUBSTRING(ContactName, 1, CHARINDEX(' ', ContactName + ' ') - 1) AS first_name_adhoc
FROM    dbo.t_w3_schools_customers;
GO
