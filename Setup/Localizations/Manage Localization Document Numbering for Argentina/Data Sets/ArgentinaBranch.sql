-----------------------------------------------------------------------------------------------------------------
-- Task: My Enterprise > Setup and Maintenance > Setup: Financials > Customer Billing > Manage Transaction Types
-- Report: Manage Transaction Types
-- Data Model: Manage Transaction Types DM
-- Data Set: ArgentinaBranch
-----------------------------------------------------------------------------------------------------------------
select hou.organization_id,
       hou.name business_unit,
       jdsda.document_sequence_context1,
       jdsda.document_sequence_context2,
       jdsda.document_sequence_context3,
       jdsda.document_sequence_context4,
       jdsda.document_sequence_context5,
       jdsda.document_sequence_context6,
       jdsda.document_sequence_context7,
       jdsda.document_sequence_context8,
       jdsda.document_sequence_context9,
       jdsda.document_sequence_context10,
       jdsda.document_sequence_name,
       jdsda.prefix_suffix_value1,
       jdsda.prefix_suffix_value2,
       jdsda.prefix_suffix_value3,
       jdsda.prefix_suffix_value4,
       jdsda.prefix_suffix_value5,
       jdsda.context_derivation_code,
       jdsda.global_attribute_date1
  from hr_operating_units hou,
       jg_doc_seq_derivations_all_f jdsda
 where hou.organization_id = jdsda.bu_id
   and sysdate between coalesce(
   jdsda.effective_start_date,
   to_date('1951-01-01',
         'YYYY-MM-DD')
) and coalesce(
   jdsda.effective_end_date,
   to_date('4712-12-31',
         'YYYY-MM-DD')
)
   and ( hou.organization_id = :pbusinessunit
    or :pbusinessunit is null )