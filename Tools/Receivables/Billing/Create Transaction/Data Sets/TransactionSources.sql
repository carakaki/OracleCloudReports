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
-- Data Set: TransactionSources
-------------------------------------------------------------------------------------------------------------
select fss.set_name,
       rbsa.name,
       rbsa.description,
       rbsa.auto_trx_numbering_flag
  from fnd_setid_sets fss,
       fnd_setid_assignments fsa,
       ra_batch_sources_all rbsa
 where fss.enterprise_id = fsa.enterprise_id
   and fss.set_id = fsa.set_id
   and fss.language = fss.source_lang
   and fsa.reference_group_name = 'AR_TRANSACTION_SOURCE'
   and fsa.determinant_type = 'BU'
   and fsa.determinant_value = :pbusinessunit
   and rbsa.set_id = fss.set_id
   and rbsa.status = 'A'
   and rbsa.batch_source_type = 'INV'
   and sysdate between coalesce(
   rbsa.start_date,
   to_date('1951-01-01',
         'YYYY-MM-DD')
) and coalesce(
   rbsa.end_date,
   to_date('4712-12-31',
         'YYYY-MM-DD')
)