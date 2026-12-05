/*********************************************************************************************
Script:   EC_IT143_6.2_fwt_by_s2_nn.sql
Purpose:  Step 2 - Begin creating an answer
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

-- Where I am now:
--   last_modified (the when) works through a trigger. I still need the who.
-- Next logical step:
--   Add a last_modified_by column and use SUSER_NAME() inside a second AFTER UPDATE trigger.
