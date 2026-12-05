select fss.set_code,
       fss.set_name,
       fsa.*
  from fnd_setid_sets fss,
       fnd_setid_assignments fsa
 where fss.enterprise_id = fsa.enterprise_id
   and fss.set_id = fsa.set_id
   and fss.language = fss.source_lang
   and fsa.reference_group_name like 'AR_TRANSACTION_TYPE'
   and fsa.determinant_type = 'BU'
   and fsa.determinant_value = :pbusinessunit