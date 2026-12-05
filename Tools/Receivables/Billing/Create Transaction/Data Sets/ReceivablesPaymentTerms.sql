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
-- Data Set: ReceivablesPaymentTerms
-------------------------------------------------------------------------------------------------------------
select fss.set_code,
       fss.set_name,
       rtl.name term_name,
       rtl.description term_description
  from fnd_setid_sets fss,
       fnd_setid_assignments fsa,
       ra_terms_b rtb,
       ra_terms_tl rtl
 where fss.enterprise_id = fsa.enterprise_id
   and fss.set_id = fsa.set_id
   and fss.language = fss.source_lang
   and fsa.reference_group_name = 'AR_PAYMENT_TERMS'
   and fsa.determinant_type = 'BU'
   and fsa.determinant_value = :pbusinessunit
   and rtb.set_id = fss.set_id
   and rtb.term_id = rtl.term_id
   and rtl.language = rtl.source_lang
   and sysdate between coalesce(
   rtb.start_date_active,
   to_date('1951-01-01',
         'YYYY-MM-DD')
) and coalesce(
   rtb.end_date_active,
   to_date('4712-12-31',
         'YYYY-MM-DD')
)