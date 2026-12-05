/*********************************************************************************************
Script:   EC_IT143_6.2_fwt_s2_nn.sql
Purpose:  Step 2 - Begin creating an answer
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

-- Where I am now:
--   The table has no column that stores a modification time.
--   A DEFAULT constraint only fills a value on INSERT, never on UPDATE.
-- Next logical step:
--   Add a last_modified date, then use an AFTER UPDATE trigger to stamp it.
