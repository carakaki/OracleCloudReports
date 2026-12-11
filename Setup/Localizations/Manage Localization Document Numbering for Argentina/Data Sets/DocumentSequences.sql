-----------------------------------------------------------------------------------------------------------------
-- Task: My Enterprise > Setup and Maintenance > Task: Manage Document Sequences
-- Report: Manage Localization Document Numbering for Argentina
-- Data Model: Manage Localization Document Numbering for Argentina DM
-- Data Set: DocumentSequences
-----------------------------------------------------------------------------------------------------------------
select fds.name document_sequence_name,
       fds.application_id,
       fds.module_id,
       fds.type,
       fds.determinant_type,
       fds.start_date,
       fds.end_date,
       fds.initial_value,
       fds.validate_transaction_date,
       fds.message_flag,
       fdsu.nextval
  from fnd_document_sequences fds,
       fnd_doc_sequence_users fdsu
 where fdsu.enterprise_id = fds.enterprise_id
   and fdsu.doc_sequence_id = fds.doc_sequence_id
   and sysdate between coalesce(
   fds.start_date,
   to_date('1951-01-01',
         'YYYY-MM-DD')
) and coalesce(
   fds.end_date,
   to_date('4712-12-31',
         'YYYY-MM-DD')
)
--   and fds.name = 'TR-INV-0050-A-01'
   and fds.application_id = :pApplicationId
   and fds.module_id = :pModuleId