-----------------------------------------------------------------------------------------------------------------
-- Task: My Enterprise > Setup and Maintenance > Setup: Financials > Customer Billing > Manage Transaction Types
-- Report: Manage Transaction Types
-- Data Model: Manage Transaction Types DM
-- Data Set: Segment2
---------------------------------------------------------------------------------------
select ffvv.flex_value,
       ffvv.description,
       ffvv.enabled_flag
  from fnd_flex_values_vl ffvv
 where sysdate between coalesce(
   ffvv.start_date_active,
   to_date('1951-01-01',
         'YYYY-MM-DD')
) and coalesce(
   ffvv.end_date_active,
   to_date('4712-12-31',
         'YYYY-MM-DD')
)
   and ffvv.value_category = :pvaluesetsegment2