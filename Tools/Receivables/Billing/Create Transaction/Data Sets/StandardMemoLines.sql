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
-- Data Set: StandardMemoLines
-------------------------------------------------------------------------------------------------------------
select fss.set_name,
       amlat.name as ml_name,
       amlat.description as ml_descr,
       amlab.line_type,
       amlab.tax_product_category
  from fnd_setid_sets fss,
       fnd_setid_assignments fsa,
       ar_memo_lines_all_b amlab,
       ar_memo_lines_all_tl amlat
 where fss.enterprise_id = fsa.enterprise_id
   and fss.set_id = fsa.set_id
   and fss.language = fss.source_lang
   and fsa.reference_group_name = 'AR_MEMO_LINES'
   and fsa.determinant_type = 'BU'
   and fsa.determinant_value = :pbusinessunit
   and amlab.set_id = fss.set_id
   and amlab.set_id = amlat.set_id
   and amlat.language = amlat.source_lang
   and amlab.memo_line_id = amlat.memo_line_id