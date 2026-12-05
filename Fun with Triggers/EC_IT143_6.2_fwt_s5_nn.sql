/*********************************************************************************************
Script:   EC_IT143_6.2_fwt_s5_nn.sql
Purpose:  Step 5 - Test that the trigger worked
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

USE [EC_IT143_DA database];
GO
-- BEFORE
SELECT CustomerID, ContactName, last_modified FROM dbo.t_w3_schools_customers WHERE CustomerID = 2;

-- Fire the trigger (any update will do)
UPDATE dbo.t_w3_schools_customers
SET    City = City
WHERE  CustomerID = 2;

-- AFTER: last_modified should now be the current date and time
SELECT CustomerID, ContactName, last_modified FROM dbo.t_w3_schools_customers WHERE CustomerID = 2;
GO
