/*********************************************************************************************
Script:   EC_IT143_6.2_fwf_s2_xx.sql
Purpose:  Step 2 - Begin creating an answer
Author:   Nathaniel
Created:  2026-11-28
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

-- Where I am now:
--   I can already get the first name. The last name is whatever comes after the LAST space.
-- Next logical step:
--   REVERSE the text so the last space becomes the first space, find it with CHARINDEX,
--   then take that many characters from the right end of the original text.
-- Edge case: a one-word name has no last name, so the result should be NULL.
