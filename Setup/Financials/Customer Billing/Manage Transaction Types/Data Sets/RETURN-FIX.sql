-------------------------------------------------------------------------------------------------------------------------------------------------
-- Reporte: Argentina Facturacion Electronica Return GS
-- Data Model: Argentina Facturacion Electronica Return GS
-- Data set: Q_INVOICES
-------------------------------------------------------------------------------------------------------------------------------------------------
-- #25290 Error Integración facturación al envío de comprobantes desordenados - Cristian A. Arakaki - 2026-10-08 - Reprocesamiento RETURN
-- Se permite el reprocesamiento de comprobantes que fueron enviados a GO SOCKET, 
-- en una primera instancia GO SOCKET responde con error y luego fiscaliza, 
-- por lo que se puede recuperar el CAE de esos comprobantes si se vuelven a consultar.
-------------------------------------------------------------------------------------------------------------------------------------------------
select regexp_replace(
   regexp_replace(
      xep.legal_entity_identifier,
      '[[:punct:]]',
      ''
   ),
   '[[:alpha:]]'
) legal_entity_identifier,
       xep.name legal_entity_name,
       rcta.legal_entity_id,
       rcta.customer_trx_id,
       to_char(
          rcta.trx_date,
          'DD-MM-YYYY'
       ) trx_date,
       rcta.trx_number orig_trx_number,
       to_number(regexp_replace(
          regexp_replace(
             substr(
                rcta.trx_number,
                instr(
                   rcta.trx_number,
                   '-',
                   1,
                   2
                ) + 1
             ),
             '[[:punct:]]',
             ''
          ),
          '[[:alpha:]]'
       )) trx_number,
       to_number(regexp_replace(
          regexp_replace(
             substr(
                rcta.trx_number,
                instr(
                   rcta.trx_number,
                   '-',
                   1,
                   1
                ) + 1,
                instr(
                   rcta.trx_number,
                   '-',
                   1,
                   2
                ) - instr(
                   rcta.trx_number,
                   '-',
                   1,
                   1
                ) - 1
             ),
             '[[:punct:]]',
             ''
          ),
          '[[:alpha:]]'
       )) series,
       hp.party_name receiver_name,
       rcta.invoice_currency_code,
       rcta.org_id,
       (
          select flv.lookup_code
            from fnd_lookup_values flv
           where flv.lookup_type = 'LACLS_AR_TRX_DOCUMENT_TYPE'
             and trim(flv.tag) = nvl(
             (
                select trim(rctt.type)
                       || substr(
                   rcta.trx_number,
                   1,
                   1
                )
                       || fsl.tag
                  from fnd_setid_assignments fsa,
                       fun_all_business_units_v bu,
                       fnd_setid_sets_vl fs,
                       fnd_lookup_types flt,
                       fnd_setid_lookups fsl
                 where fsa.determinant_type = 'BU'
                   and flt.lookup_type = 'LACLS_AR_BU_BRANCHES'
                   and bu.bu_id = rcta.org_id -- ORG ID - BU
                   and fsa.reference_group_name = 'AR_TRANSACTION_TYPE'
                   and fsl.enabled_flag = 'Y'
                   and nvl(
                   fsl.end_date_active,
                   sysdate
                ) >= sysdate
                   and fsa.determinant_value = bu.bu_id
                   and fsa.set_id = fs.set_id
                   and fsl.set_id = fs.set_id
                   and fsl.lookup_type = flt.lookup_type
                   and flt.reference_group_name = fsa.reference_group_name
                   and fsl.lookup_code = substr(
                   rcta.trx_number,
                   instr(
                           rcta.trx_number,
                           '-'
                        ) + 1,
                   (instr(
                           rcta.trx_number,
                           '-',
                           1,
                           2
                        ) -(instr(
                           rcta.trx_number,
                           '-'
                        ) + 1))
                )
             ),
             trim(rctt.type)
             || substr(
                  rcta.trx_number,
                  1,
                  1
               )
          )
             and nvl(
             flv.end_date_active,
             sysdate
          ) >= sysdate
             and flv.language = userenv('LANG')
             and flv.enabled_flag = 'Y'
       ) trx_type,
       (
          select --cacasant 10-12-2019 Treat scenario where one Document Type referes to more than one transaction type
           decode(
             length(to_number(regexp_replace(
                flv.lookup_code,
                '[^0-9]'
             ))),
             1,
             lpad(
                to_number(regexp_replace(
                   flv.lookup_code,
                   '[^0-9]'
                )),
                2,
                '0'
             ),
             to_number(regexp_replace(
                flv.lookup_code,
                '[^0-9]'
             ))
          )
            from fnd_lookup_values flv
           where flv.lookup_type = 'LACLS_AR_TRX_DOCUMENT_TYPE'
          --cacasant 21-Jun-2019 Rule to get PYME Doc.Type and    flv.tag         = rctt.type||SUBSTR(rcta.trx_number, 1, 1) -- rcta.TRX_CLASS||SUBSTR(rcta.trx_number, 1, 1)
             and trim(flv.tag) = nvl(
             (
                select trim(rctt.type)
                       || substr(
                   rcta.trx_number,
                   1,
                   1
                )
                       || fsl.tag
                  from fnd_setid_assignments fsa,
                       fun_all_business_units_v bu,
                       fnd_setid_sets_vl fs,
                       fnd_lookup_types flt,
                       fnd_setid_lookups fsl
                 where fsa.determinant_type = 'BU'
                   and flt.lookup_type = 'LACLS_AR_BU_BRANCHES'
                   and bu.bu_id = rcta.org_id -- ORG ID - BU
                   and fsa.reference_group_name = 'AR_TRANSACTION_TYPE'
                   and fsl.enabled_flag = 'Y'
                   and nvl(
                   fsl.end_date_active,
                   sysdate
                ) >= sysdate
                   and fsa.determinant_value = bu.bu_id
                   and fsa.set_id = fs.set_id
                   and fsl.set_id = fs.set_id
                   and fsl.lookup_type = flt.lookup_type
                   and flt.reference_group_name = fsa.reference_group_name
                   and fsl.lookup_code = substr(
                   rcta.trx_number,
                   instr(
                           rcta.trx_number,
                           '-'
                        ) + 1,
                   (instr(
                           rcta.trx_number,
                           '-',
                           1,
                           2
                        ) -(instr(
                           rcta.trx_number,
                           '-'
                        ) + 1))
                )
             ),
             trim(rctt.type)
             || substr(
                  rcta.trx_number,
                  1,
                  1
               )
          )
             and nvl(
             flv.end_date_active,
             sysdate
          ) >= sysdate
             and flv.language = userenv('LANG')
             and flv.enabled_flag = 'Y'
       ) trx_type_ws_return
     --
     -- FLEXFIELD
     --
       ,
       nvl(
          &ar_efd_cae_number,
          'LACLSNULL'
       ) lacls_ar_efd_cae_number,
       nvl(
          &ar_efd_cae_date,
          'LACLSNULL'
       ) lacls_ar_efd_cae_date,
       nvl(
          &ar_efd_status,
          'LACLSNULL'
       ) lacls_ar_efd_status,
       nvl(
          &ar_efd_message,
          'LACLSNULL'
       ) lacls_ar_efd_message,
       rcta.attribute_category rcta_attribute_category,
       (
          select fsl.tag
            from fnd_setid_assignments fsa,
                 fun_all_business_units_v bu,
                 fnd_setid_sets_vl fs,
                 fnd_lookup_types flt,
                 fnd_setid_lookups fsl
           where fsa.determinant_type = 'BU'
             and flt.lookup_type = 'LACLS_AR_BU_BRANCHES'
             and bu.bu_id = rcta.org_id -- ORG ID - BU
             and fsa.reference_group_name = 'AR_TRANSACTION_TYPE'
             and fsl.enabled_flag = 'Y'
             and nvl(
             fsl.end_date_active,
             sysdate
          ) >= sysdate
             and fsa.determinant_value = bu.bu_id
             and fsa.set_id = fs.set_id
             and fsl.set_id = fs.set_id
             and fsl.lookup_type = flt.lookup_type
             and flt.reference_group_name = fsa.reference_group_name
             and fsl.lookup_code = substr(
             rcta.trx_number,
             instr(
                rcta.trx_number,
                '-'
             ) + 1,
             (instr(
                rcta.trx_number,
                '-',
                1,
                2
             ) -(instr(
                rcta.trx_number,
                '-'
             ) + 1))
          )
       ) trx_branche_flag
  from hz_parties hp,
       hz_cust_accounts hcaa,
       ra_cust_trx_types_all rctt,ra_customer_trx_all rcta
  left join xle_entity_profiles xep
on xep.legal_entity_id = nvl(
      :p_legal_entity,
      xep.legal_entity_id
   )
   and xep.legal_entity_id = rcta.legal_entity_id
 where rctt.cust_trx_type_seq_id = rcta.cust_trx_type_seq_id
   and rcta.trx_date >= trunc(sysdate - :p_days)
   and rcta.complete_flag = 'Y'
   and hp.party_id = hcaa.party_id
   and hcaa.cust_account_id = rcta.bill_to_customer_id   
-- > #25290 Error Integración facturación al envío de comprobantes desordenados - Cristian A. Arakaki - 2026-10-08 - Reprocesamiento RETURN
--   AND UPPER(&AR_EFD_STATUS) IN ('SENT', 'WAITING')
   and ( 
    -- Procesamiento de estados original
    upper(&ar_efd_status) in ( 'SENT',
                                    'WAITING' )
    -- or upper(&ar_efd_status) = 'ERROR' -- Esto devuelve registros
    or 
    -- > Reprocesamiento RETURN
     exists (
   select 'x'
     from fnd_lookup_values flv
    where flv.lookup_type = 'LACLS_AR_EFD_RETURN_FIX_CUSTOM'
      and language = userenv('LANG') -- flv.source_lang
      and flv.enabled_flag = 'Y'
      and sysdate between coalesce(
      flv.start_date_active,
      sysdate
   ) and nvl(
      flv.end_date_active,
      sysdate
   )
      and upper(&ar_efd_status) = flv.tag -- ESTADO "ERROR"
      and ( upper(&ar_efd_message) like flv.meaning or trim(&ar_efd_message) is null)
) -- < Reprocesamiento RETURN
 ) -- < Procesamiento de estados original + Reprocesamiento RETURN
-- < #25290 Error Integración facturación al envío de comprobantes desordenados - Cristian A. Arakaki - 2026-10-08 - Reprocesamiento RETURN
   --AND rcta.trx_number = 'A-8000-00000010'
   and rcta.attribute_category = :column_contex_code