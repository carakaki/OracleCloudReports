-------------------------------------------------------------------------------------------------------------
-- Oracle Cloud Applications BI Publisher Report
-- Description: BI Publisher reports with Setup and Maintenance data for Support and Documentation purposes. 
-- Version: 26D
-------------------------------------------------------------------------------------------------------------
-- Updated by: https://github.com/carakaki - https://www.linkedin.com/in/cristian-arakaki/
-- Last update: 2026-12-05
-------------------------------------------------------------------------------------------------------------
-- Task: Receivables > Billing > Task: Create Transaction
-- Report: Create Transaction
-- Data Model: Create Transaction DM
-- Data Set: Salespersons
-------------------------------------------------------------------------------------------------------------
select salesrep_number,
       name
  from fnd_setid_sets fss,
       fnd_setid_assignments fsa,
       ra_salesreps rs
 where fss.enterprise_id = fsa.enterprise_id
   and fss.set_id = fsa.set_id
   and fss.language = fss.source_lang
   and fsa.reference_group_name = 'HZ_SALES_PERSON'
   and fsa.determinant_type = 'BU'
   and fsa.determinant_value = :pbusinessunit
   and rs.set_id = fss.set_id
   and rs.status = 'A'
   and sysdate between coalesce(
   rs.start_date_active,
   to_date('1951-01-01',
         'YYYY-MM-DD')
) and coalesce(
   rs.end_date_active,
   to_date('4712-12-31',
         'YYYY-MM-DD')
)