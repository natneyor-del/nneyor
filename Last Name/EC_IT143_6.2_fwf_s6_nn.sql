/*********************************************************************************************
Script:   EC_IT143_6.2_fwf_s6_nn.sql
Purpose:  Step 6 - Compare UDF results to ad hoc query results
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

USE [EC_IT143_DA database];
GO
-- Expected: first_name_adhoc and first_name_udf are identical on every row.
SELECT  CustomerID,
        ContactName,
        SUBSTRING(ContactName, 1, CHARINDEX(' ', ContactName + ' ') - 1) AS first_name_adhoc,
        dbo.ufn_get_first_name(ContactName)                               AS first_name_udf
FROM    dbo.t_w3_schools_customers;
GO
