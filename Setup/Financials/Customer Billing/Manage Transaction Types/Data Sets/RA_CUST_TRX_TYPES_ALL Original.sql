-----------------------------------------------------------------------------------------------------------------
-- Task: My Enterprise > Setup and Maintenance > Setup: Financials > Customer Billing > Manage Transaction Types
-- Report: Manage Transaction Types
-- Data Model: Manage Transaction Types DM
-- Data Set: RA_CUST_TRX_TYPES_ALL
-----------------------------------------------------------------------------------------------------------------
select rctta.cust_trx_type_seq_id,
       fss.set_name,
       rctta.legal_entity_id,
       rctta.name,
       rctta.description,
       (
          select lkp.meaning
            from fnd_lookup_values lkp
           where 1 = 1
			  --Lookup--
             and lkp.lookup_type = 'AR_ALL_DOC_CLASSES'
             and lkp.language = 'E'
             and sysdate between nvl(
             lkp.start_date_active,
             sysdate
          ) and nvl(
             lkp.end_date_active,
             sysdate
          )
			  --JOIN--
             and lkp.lookup_code = rctta.type
       ) type,
       (
          select lkp.meaning
            from fnd_lookup_values lkp
           where 1 = 1
			  --Lookup--
             and lkp.lookup_type = 'INVOICE_TRX_STATUS'
             and lkp.language = 'E'
             and sysdate between nvl(
             lkp.start_date_active,
             sysdate
          ) and nvl(
             lkp.end_date_active,
             sysdate
          )
			  --JOIN--
             and lkp.lookup_code = rctta.default_status
       ) default_status,
       (
          select lkp.meaning
            from fnd_lookup_values lkp
           where 1 = 1
			  --Lookup--
             and lkp.lookup_type = 'SIGN'
             and lkp.language = 'E'
             and sysdate between nvl(
             lkp.start_date_active,
             sysdate
          ) and nvl(
             lkp.end_date_active,
             sysdate
          )
			  --JOIN--
             and lkp.lookup_code = rctta.creation_sign
       ) creation_sign
		--, RCTTA.ALLOW_FREIGHT_FLAG
       ,
       (
          select lkp.meaning
            from fnd_lookup_values lkp
           where 1 = 1
			  --Lookup--
             and lkp.lookup_type = 'YES_NO'
             and lkp.language = 'E'
             and sysdate between lkp.start_date_active and lkp.end_date_active
			  --JOIN--
             and lkp.lookup_code = rctta.allow_freight_flag
       ) allow_freight_flag
		--, RCTTA.POST_TO_GL
       ,
       (
          select lkp.meaning
            from fnd_lookup_values lkp
           where 1 = 1
			  --Lookup--
             and lkp.lookup_type = 'YES_NO'
             and lkp.language = 'E'
             and sysdate between lkp.start_date_active and lkp.end_date_active
			  --JOIN--
             and lkp.lookup_code = rctta.post_to_gl
       ) post_to_gl
		--, RCTTA.ALLOW_OVERAPPLICATION_FLAG
       ,
       (
          select lkp.meaning
            from fnd_lookup_values lkp
           where 1 = 1
			  --Lookup--
             and lkp.lookup_type = 'YES_NO'
             and lkp.language = 'E'
             and sysdate between lkp.start_date_active and lkp.end_date_active
			  --JOIN--
             and lkp.lookup_code = rctta.allow_overapplication_flag
       ) allow_overapplication_flag
		--, RCTTA.NATURAL_APPLICATION_ONLY_FLAG
       ,
       (
          select lkp.meaning
            from fnd_lookup_values lkp
           where 1 = 1
			  --Lookup--
             and lkp.lookup_type = 'YES_NO'
             and lkp.language = 'E'
             and sysdate between lkp.start_date_active and lkp.end_date_active
			  --JOIN--
             and lkp.lookup_code = rctta.natural_application_only_flag
       ) natural_application_only_flag
		--, RCTTA.EXCLUDE_FROM_LATE_CHARGES
       ,
       (
          select lkp.meaning
            from fnd_lookup_values lkp
           where 1 = 1
			  --Lookup--
             and lkp.lookup_type = 'YES_NO'
             and lkp.language = 'E'
             and sysdate between lkp.start_date_active and lkp.end_date_active
			  --JOIN--
             and lkp.lookup_code = rctta.exclude_from_late_charges
       ) exclude_from_late_charges
		--, RCTTA.ATTRIBUTE1 AS PUBLICA_DEUDA
       ,
       (
          select lkp.meaning
            from fnd_lookup_values lkp
           where 1 = 1
			  --Lookup--
             and lkp.lookup_type = 'YES_NO'
             and lkp.language = 'E'
             and sysdate between lkp.start_date_active and lkp.end_date_active
			  --JOIN--
             and lkp.lookup_code = rctta.attribute1
       ) publica_deuda
		--, RCTTA.ATTRIBUTE3 AS FACTURA_ELECTRONICA
       ,
       (
          select lkp.meaning
            from fnd_lookup_values lkp
           where 1 = 1
			  --Lookup--
             and lkp.lookup_type = 'YES_NO'
             and lkp.language = 'E'
             and sysdate between lkp.start_date_active and lkp.end_date_active
			  --JOIN--
             and lkp.lookup_code = rctta.attribute3
       ) factura_electronica
		--<-- SORA-1020 - Garcia Eduardo Jose - 2020-07-22
       ,
       rctta.start_date,
       rctta.end_date,
       rctta_cmt.name as credit_memo_type_name,
       rctta.default_term,
       rctta.attribute_category,
       rctta.attribute2 as concepto,
       rctta.attribute5 as tipo_operacion,
       rctta.attribute_category as valor_contexto,
       rctta.attribute4 as concept_code
		-- , RCTTA.DOCUMENT_TYPE
		----> SORA-1020 - Garcia Eduardo Jose - 2020-08-10
       ,
       nvl(
          (
             select jdsda.prefix_suffix_value2
               from jg_doc_seq_derivations_all_f jdsda,
                    hr_organization_units hou
              where jdsda.bu_id = hou.organization_id
                and jdsda.document_sequence_context3 = rctta.name
                and jdsda.document_sequence_context1 = 'A'
                and sysdate between effective_start_date and effective_end_date
                and hou.name = fss.set_name
          ),
          (
             select jdsda.prefix_suffix_value2
               from jg_doc_seq_derivations_all_f jdsda,
                    hr_organization_units hou
              where jdsda.bu_id = hou.organization_id
                and jdsda.document_sequence_context3 is null
                and jdsda.document_sequence_context2 = rctta.type
                and jdsda.document_sequence_context1 = 'A'
                and sysdate between effective_start_date and effective_end_date
                and hou.name = fss.set_name
          )
       ) punto_de_venta_a,
       nvl(
          (
             select jdsda.prefix_suffix_value2
               from jg_doc_seq_derivations_all_f jdsda,
                    hr_organization_units hou
              where jdsda.bu_id = hou.organization_id
                and jdsda.document_sequence_context3 = rctta.name
                and jdsda.document_sequence_context1 = 'B'
                and sysdate between effective_start_date and effective_end_date
                and hou.name = fss.set_name
          ),
          (
             select jdsda.prefix_suffix_value2
               from jg_doc_seq_derivations_all_f jdsda,
                    hr_organization_units hou
              where jdsda.bu_id = hou.organization_id
                and jdsda.document_sequence_context3 is null
                and jdsda.document_sequence_context2 = rctta.type
                and jdsda.document_sequence_context1 = 'B'
                and sysdate between effective_start_date and effective_end_date
                and hou.name = fss.set_name
          )
       ) punto_de_venta_b,
       nvl(
          (
             select jdsda.prefix_suffix_value2
               from jg_doc_seq_derivations_all_f jdsda,
                    hr_organization_units hou
              where jdsda.bu_id = hou.organization_id
                and jdsda.document_sequence_context3 = rctta.name
                and jdsda.document_sequence_context1 = 'E'
                and sysdate between effective_start_date and effective_end_date
                and hou.name = fss.set_name
          ),
          (
             select jdsda.prefix_suffix_value2
               from jg_doc_seq_derivations_all_f jdsda,
                    hr_organization_units hou
              where jdsda.bu_id = hou.organization_id
                and jdsda.document_sequence_context3 is null
                and jdsda.document_sequence_context2 = rctta.type
                and jdsda.document_sequence_context1 = 'E'
                and sysdate between effective_start_date and effective_end_date
                and hou.name = fss.set_name
          )
       ) punto_de_venta_e
  from fnd_setid_sets fss,
       fnd_setid_assignments fsa,
       ra_cust_trx_types_all rctta,
       ra_cust_trx_types_all rctta_cmt
 where fss.enterprise_id = fsa.enterprise_id
   and fss.set_id = fsa.set_id
   and fss.language = fss.source_lang
   and fsa.reference_group_name = 'AR_PAYMENT_TERMS'
   and fsa.determinant_type = 'BU'
   and rctta.set_id = fss.set_id
   and fss.language = 'E'
   and rctta.credit_memo_type_seq_id = rctta_cmt.cust_trx_type_seq_id (+)
   and fss.set_name = nvl(
   :p_businessunit,
   fss.set_name
)
   and :p_activo is null