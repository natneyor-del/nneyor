/*********************************************************************************************
Script:   EC_IT143_6.2_fwf_s7_nn.sql
Purpose:  Step 7 - '0 results expected' test
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

USE [EC_IT143_DA database];
GO

WITH compare AS
(
    SELECT  CustomerID,
            ContactName,
            SUBSTRING(ContactName, 1, CHARINDEX(' ', ContactName + ' ') - 1) AS first_name_adhoc,
            dbo.ufn_get_first_name(ContactName)                               AS first_name_udf
    FROM    dbo.t_w3_schools_customers
)
SELECT *
FROM   compare
WHERE  ISNULL(first_name_adhoc, '') <> ISNULL(first_name_udf, '');   -- 0 rows = function works
GO
