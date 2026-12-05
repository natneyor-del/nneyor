/*********************************************************************************************
Script:   EC_IT143_6.2_fwf_s4_nn.sql
Purpose:  Step 4 - Research and test a solution
Author:   Nathaniel
Created:  2026-12-05
Table:    dbo.t_w3_schools_customers (EC_IT143_DA)
*********************************************************************************************/

-- Research:
--   https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
--   https://learn.microsoft.com/en-us/sql/t-sql/functions/left-transact-sql
--   https://learn.microsoft.com/en-us/sql/t-sql/functions/substring-transact-sql
-- What I learned: CHARINDEX finds the first space; LEFT/SUBSTRING take the text before it;
--   adding ' ' avoids an error for one-word names; LTRIM/RTRIM remove stray spaces.

SELECT  v.name_text,
        LEFT(LTRIM(RTRIM(v.name_text)),
             CHARINDEX(' ', LTRIM(RTRIM(v.name_text)) + ' ') - 1) AS first_name_test
FROM (VALUES ('Maria Anders'), ('  Ana Trujillo'), ('Madonna'), ('Jean Claude Van Damme')) AS v(name_text);
