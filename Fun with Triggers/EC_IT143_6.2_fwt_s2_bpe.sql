/*
File: EC_IT143_6.2_fwt_s2_bpe.sql
Author: Blessing Peter Effiong
Date: 2026-12-01
Step 2: Begin creating an answer.
*/

-- Where I am right now:
-- A DEFAULT constraint only sets a value when a new row is inserted (INSERT),
-- not when an existing row is changed (UPDATE).
-- To track when a record is modified, I need an AFTER UPDATE trigger on dbo.t_w3_schools_customers.

-- Next logical step:
-- Research and test how SYSDATETIME() and SUSER_NAME() work in Step 3 before building the trigger.