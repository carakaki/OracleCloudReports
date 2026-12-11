-----------------------------------------------------------------------------------------------------------------
-- Task: My Enterprise > Setup and Maintenance > Setup: Financials > Customer Billing > Manage Transaction Types
-- Report: Manage Transaction Types
-- Data Model: Manage Transaction Types DM
-- Data Set: ArgentinaBranch
-----------------------------------------------------------------------------------------------------------------
select hou.name business_unit,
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
       jdsda.global_attribute_date1,
       fds.name,
       fds.validate_transaction_date,
       fds.message_flag,
       fds.start_date,
       fds.type,
       fds.determinant_type,
       fds.initial_value,
       fdsu.nextval
  from hr_operating_units hou,
       jg_doc_seq_derivations_all_f jdsda,
       fnd_document_sequences fds,
       fnd_doc_sequence_users fdsu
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
   and fds.name = jdsda.document_sequence_name
   and sysdate between coalesce(
   fds.start_date,
   to_date('1951-01-01',
         'YYYY-MM-DD')
) and coalesce(
   fds.end_date,
   to_date('4712-12-31',
         'YYYY-MM-DD')
)
   and fdsu.enterprise_id = fds.enterprise_id
   and fdsu.doc_sequence_id = fds.doc_sequence_id
--   and jdsda.document_sequence_context3 = 'Fc Cr Cable Loc MLTR'
   and ( hou.organization_id = :pbusinessunit
    or :pbusinessunit is null )