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
-- Data Set: Customers
-------------------------------------------------------------------------------------------------------------
select distinct hp.party_number,
                hp.party_name,
                zr.tax_regime_code,
                zr.registration_type_code,
                zr.registration_number,
                zr.validation_type,
                zr.effective_from,
                zr.effective_to,
                zr.default_registration_flag,
                hca.account_number,
                hca.account_name,
                hcsu.site_use_code,
                hcsu.start_date site_use_start_date,
                hcsu.end_date site_use_end_date,
                (
                   select min(name)
                     from hr_all_organization_units hao
                    where hao.organization_id = ref_acc.bu_id
                ) ref_acct_bu,
                (
                   select min(gcc.concatenated_segments)
                     from gl_code_combinations gcc
                    where gcc.code_combination_id = ref_acc.rev_ccid
                ) rev_ref_account,
                (
                   select min(gcc.concatenated_segments)
                     from gl_code_combinations gcc
                    where gcc.code_combination_id = ref_acc.rec_ccid
                ) rec_ref_account
---------------------------------------------------------------------
/*
                hp.jgzz_fiscal_code,
                to_char(
                   hp.creation_date,
                   'DD-MON-YYYY'
                ) party_creation_date,
                decode(
                   hca.cust_account_id,
                   null,
                   'N',
                   'Y'
                ) customer_flag,
                decode(
                   ps.vendor_id,
                   null,
                   'N',
                   'Y'
                ) supplier_flag,
                ps.segment1 supplier_number,
               -- > #ST20261103 API Clientes - 2026-11-03 - Cristian A. Arakaki - Account Address Set
                hcas.set_id,
                fss_hcas.set_code,
                fss_hcas.set_name,
               -- < #ST20261103 API Clientes - 2026-11-03 - Cristian A. Arakaki - Account Address Set
                to_char(
                   hcas.creation_date,
                   'DD-MON-YYYY'
                ) site_creation_date,
                to_char(
                   hcas.start_date,
                   'DD-MON-YYYY'
                ) site_start_date,
                to_char(
                   hcas.end_date,
                   'DD-MON-YYYY'
                ) site_end_date,

                hps.orig_system_reference party_site_osdr,
                hl.orig_system_reference location_osdr,
                hl.address1 address,
                hl.address2 address2,
                ft.territory_short_name country,
                -- > #25376 Carga inicial LSI - 2026-10-22 - Cristian A. Arakaki - Estado (location)
                hl.state state,
                -- < #25376 Carga inicial LSI - 2026-10-22 - Cristian A. Arakaki - Estado (location)
                hl.province province,
                hl.attribute4 publica_deuda,
                hl.attribute1 loc_attribute1,
                hl.attribute2 loc_attribute2,
                hl.attribute3 loc_attribute3,
                hl.attribute5
                || ' '
                || hl.attribute_number1 anticipo,
                hl.attribute6 mail_cliente,
                hosr_psu.orig_system_reference party_site_use_osdr,
                (
                   select min(hcpc.name)
                     from hz_cust_profile_classes hcpc,
                          hz_customer_profiles_f hcp
                    where hcpc.profile_class_id = hcp.profile_class_id
                      and hcp.site_use_id = hcsu.site_use_id
                ) customer_profile_name,
                (
                   select min(hcpc.name)
                     from hz_cust_profile_classes hcpc,
                          hz_customer_profiles_f hcp
                    where hcpc.profile_class_id = hcp.profile_class_id
                      and hcp.cust_account_id = hca.cust_account_id
                      and hcp.site_use_id is null
                ) account_profile_name,
                hp.orig_system_reference org_orig_system_reference,
                hosr.orig_system,
                hca.orig_system_reference acc_orig_system_reference,
                hcas.orig_system_reference cas_orig_system_reference,
                nvl(
                   hosr_csu.orig_system_reference,
                   hcsu.orig_system_reference
                ) csu_orig_system_reference,
                hcas.cust_acct_site_id,
                ref_acc.ledger_id,
                contactos.contact_name contacto_primario,
                contactos.contact_document_type,
                contactos.contact_document_number,
                contactos.email_address,
                hps.party_site_number site_number,
                hcsu.location site_use_number,
                */
-------------------------------------------------------------------------------------
-- CAA FROM principal
-------------------------------------------------------------------------------------
  from hz_parties hp,
       zx_registrations zr,
       zx_party_tax_profile zptp,
       zx_regimes_vl zrv,
       hz_orig_sys_references hosr,
       hz_cust_accounts hca,
       fnd_setid_sets fss_hcas,
       hz_cust_acct_sites_all hcas,
       hz_cust_site_uses_all hcsu,
       hz_orig_sys_references hosr_csu,
       hz_party_sites hps,
       hz_party_site_uses hpsu,
       hz_orig_sys_references hosr_psu,
       hz_locations hl,
       fnd_territories_vl ft,
       ar_ref_accounts_all ref_acc
-------------------------------------------------------------------------------------
-- CAA WHERE principal
-------------------------------------------------------------------------------------
 where 1 = 1
   and hp.party_type = 'ORGANIZATION'
   and zptp.party_id (+) = hp.party_id
   and zptp.party_type_code (+) = 'THIRD_PARTY'
   and nvl(
   zptp.site_flag,
   'N'
) = 'N'
   and zr.party_tax_profile_id (+) = zptp.party_tax_profile_id
   and zrv.tax_regime_code (+) = zr.tax_regime_code
   and nvl(
   zrv.regime_type_flag,
   'X'
) != 'W'
   and hosr.owner_table_id (+) = hp.party_id
   and hca.party_id (+) = hp.party_id
   and hcas.cust_account_id (+) = hca.cust_account_id
   -- > #ST20261103 API Clientes - 2026-11-03 - Cristian A. Arakaki - Account Address Set
   and fss_hcas.set_id (+) = hcas.set_id
   and fss_hcas.language (+) = :xdo_user_report_oracle_lang 
   -- < #ST20261103 API Clientes - 2026-11-03 - Cristian A. Arakaki - Account Address Set
   and hcsu.cust_acct_site_id (+) = hcas.cust_acct_site_id
   and hosr_csu.owner_table_id (+) = hcsu.site_use_id
   and hps.party_site_id (+) = hcas.party_site_id
   and hl.location_id (+) = hps.location_id
   and ft.territory_code (+) = hl.country
   and hpsu.party_site_id (+) = hps.party_site_id
   and hosr_psu.owner_table_id (+) = hpsu.party_site_use_id
   and hosr_psu.owner_table_name (+) = 'HZ_PARTY_SITE_USES'
   and hpsu.site_use_type (+) = hcsu.site_use_code
   and ref_acc.source_ref_table (+) = 'HZ_CUST_SITE_USES_ALL'
   and ref_acc.source_ref_account_id (+) = hcsu.site_use_id
   and sysdate between coalesce(
   hcsu.start_date,
   to_date('1951-01-01',
         'YYYY-MM-DD')
) and coalesce(
   hcsu.end_date,
   to_date('4712-12-31',
         'YYYY-MM-DD')
)
   and ref_acc.bu_id = :pbusinessunit
 order by upper(hp.party_name)