-------------------------------------------------------------------------------------------------------------
-- Oracle Cloud Applications BI Publisher Report
-- Description: BI Publisher reports with Setup and Maintenance data for Support and Documentation purposes. 
-- Version: 26D
-------------------------------------------------------------------------------------------------------------
-- Updated by: https://github.com/carakaki - https://www.linkedin.com/in/cristian-arakaki/
-- Last update: 2026-12-05
-------------------------------------------------------------------------------------------------------------
-- Task: Receivables > Billing > Create Transaction
-- Report: Create Transaction
-- Data Model: Create Transaction DM
-- Data Set: ConversionTypes
------------------------------------------------------------------------------------------------------------------------------------
select gdct.conversion_type,
       gdct.user_conversion_type,
       gdct.description
  from gl_daily_conversion_types gdct