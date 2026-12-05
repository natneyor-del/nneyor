/*********************************************************************************************
Script:   EC_IT143_6.2_fwf_s2_nn.sql
Purpose:  Step 2 - Begin creating an answer
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

-- Where I am now:
--   ContactName holds values like 'Maria Anders' (first name, a space, then last name).
-- Next logical step:
--   Find the position of the first space with CHARINDEX, then take every character before it.
-- Edge cases to think about: extra spaces around the name, or a name with no space at all.
