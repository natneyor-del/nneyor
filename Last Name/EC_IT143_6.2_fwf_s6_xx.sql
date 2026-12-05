/*********************************************************************************************
Script:   EC_IT143_6.2_fwf_s6_xx.sql
Purpose:  Step 6 - Compare UDF results to ad hoc query results
Author:   Nathaniel
Created:  2026-11-28
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

USE EC_IT143_DA;
GO
SELECT  CustomerID,
        ContactName,
        CASE WHEN CHARINDEX(' ', LTRIM(RTRIM(ContactName))) = 0 THEN NULL
             ELSE REVERSE(LEFT(REVERSE(LTRIM(RTRIM(ContactName))),
                               CHARINDEX(' ', REVERSE(LTRIM(RTRIM(ContactName)))) - 1))
        END                                   AS last_name_adhoc,
        dbo.ufn_get_last_name(ContactName)    AS last_name_udf
FROM    dbo.t_w3_schools_customers;
GO
