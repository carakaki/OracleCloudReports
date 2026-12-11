-------------------------------------------------------------------------------------------------------------
-- Oracle Cloud Applications BI Publisher Report
-- Description: BI Publisher reports with Setup and Maintenance data for Support and Documentation purposes. 
-- Version: 26D
-------------------------------------------------------------------------------------------------------------
-- Updated by: https://github.com/carakaki - https://www.linkedin.com/in/cristian-arakaki/
-- Last update: 2026-12-05
-----------------------------------------------------------------------------------------------------------------
-- Task: My Enterprise > Setup and Maintenance > Setup: Financials > Customer Billing > Manage Transaction Types
-- Report: Manage Transaction Types
-- Data Model: Manage Transaction Types DM
-- List of Values: lovBusinessUnits
-------------------------------------------------------------------------------------------------------------
select org.name pvalue,
       org.organization_id pid
  from hr_all_organization_units_f_vl org,
       hr_org_unit_classifications_x cls
 where cls.organization_id = org.organization_id
   and cls.classification_code = 'FUN_BUSINESS_UNIT'