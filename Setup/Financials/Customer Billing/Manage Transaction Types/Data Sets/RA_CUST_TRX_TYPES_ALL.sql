-----------------------------------------------------------------------------------------------------------------
-- Task: My Enterprise > Setup and Maintenance > Setup: Financials > Customer Billing > Manage Transaction Types
-- Report: Manage Transaction Types
-- Data Model: Manage Transaction Types DM
-- Data Set: RA_CUST_TRX_TYPES_ALL
-----------------------------------------------------------------------------------------------------------------
select rctta.cust_trx_type_seq_id,
       fss.set_name,
       rctta.legal_entity_id,
       fsa.determinant_value as bu_id,
       rctta.name as trx_type_name,
       rctta.description,
       rctta.type,
       rctta.default_status,
       rctta.creation_sign,
       rctta.allow_freight_flag,
       rctta.post_to_gl,
       rctta.allow_overapplication_flag,
       rctta.natural_application_only_flag,
       rctta.exclude_from_late_charges,
       rctta.start_date,
       rctta.end_date,
       rctta_cmt.name as credit_memo_type_name,
       rctta.default_term,
       rctta.attribute_category,
       rctta.attribute1,
       rctta.attribute2,
       rctta.attribute3,
       rctta.attribute4,
       rctta.attribute5
  from fnd_setid_sets fss,
       fnd_setid_assignments fsa,
       ra_cust_trx_types_all rctta,
       ra_cust_trx_types_all rctta_cmt
 where fss.enterprise_id = fsa.enterprise_id
   and fss.set_id = fsa.set_id
   and fss.language = fss.source_lang
   and fsa.reference_group_name = 'AR_TRANSACTION_TYPE'
   and fsa.determinant_type = 'BU'
   and rctta.set_id = fss.set_id
   and rctta.credit_memo_type_seq_id = rctta_cmt.cust_trx_type_seq_id (+)
   and ( fsa.determinant_value = :pbusinessunit
    or :pbusinessunit is null )