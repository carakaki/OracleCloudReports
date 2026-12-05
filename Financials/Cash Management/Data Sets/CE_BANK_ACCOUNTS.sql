-- ---------------------------------------------------------------------
-- Report: Cash Management
-- Data Model: Cash Management DM
-- Data Set: CE_BANK_ACCOUNTS
-- Manage Bank Accounts (Gestionar cuentas bancarias)
-- ---------------------------------------------------------------------
select cba.bank_account_id cba_bank_account_id,
-- ------------------------------------------
-- Bank Account
-- ------------------------------------------
       hp_bank.party_name cba_bank,
       hp_bank_branch.party_name cba_bank_branch,
       cba.bank_account_name cba_bank_account_name,
       cba.bank_account_num cba_bank_account_num,
       cba.currency_code cba_currency_code,
       xep.name cba_xep_name,
       cba.bank_account_type cba_bank_account_type,
       cba.description cba_description,
       cba.ap_use_allowed_flag cba_ap_use_allowed_flag,
       cba.ar_use_allowed_flag cba_ar_use_allowed_flag,
-- ------------------------------------------
-- General
-- ------------------------------------------
/*
       cba.cash_clearing_ccid,
       cba.bank_charges_ccid,
       cba.fx_charge_ccid,
       cba.cash_ccid_fixed_segments,
       */
       cba.asset_code_combination_id,
       ( gcc_recon_diff.segment1
         || '-'
         || gcc_recon_diff.segment2
         || '-'
         || gcc_recon_diff.segment3
         || '-'
         || gcc_recon_diff.segment4
         || '-'
         || gcc_recon_diff.segment5
         || '-'
         || gcc_recon_diff.segment6
         || '-'
         || gcc_recon_diff.segment7
         || '-'
         || gcc_recon_diff.segment8
         || '-'
         || gcc_recon_diff.segment9
         || '-' || gcc_recon_diff.segment10 ) cba_recon_diff,
       :pactivo cba_active,
-- ------------------------------------------
-- Controls
-- ------------------------------------------
       crr.ruleset_name cba_crr_ruleset_name,
       crtr.tolerance_rule_name cba_crtr_tolerance_rule_name,
       cba.recon_start_date cba_recon_start_date,
       gdct.user_conversion_type cba_gdct_bank_exchange_rate
  from ce_bank_accounts cba,
       hz_parties hp_bank,
       hz_parties hp_bank_branch,
       xle_entity_profiles xep,
       gl_code_combinations gcc_recon_diff,
       ce_recon_rulesets crr,
       ce_recon_tolerance_rules crtr,
       gl_daily_conversion_types gdct
 where cba.bank_id = hp_bank.party_id
   and cba.bank_id = hp_bank_branch.party_id
   and cba.account_owner_org_id = xep.legal_entity_id
   and cba.recon_difference_ccid = gcc_recon_diff.code_combination_id (+)
   and cba.recon_ruleset_id = crr.recon_ruleset_id (+)
   and cba.manual_tolerance_rule_id = crtr.recon_tolerance_rule_id (+)
   and cba.bank_exchange_rate_type = gdct.conversion_type (+)
   and xep.legal_entity_id in ( :plegalentities )
   and ( ( :pactivo = 'Y'
   and sysdate between cba.start_date and coalesce(
   cba.end_date,
   sysdate
) )
    or ( :pactivo = 'N'
   and not sysdate between cba.start_date and coalesce(
   cba.end_date,
   sysdate
) ) )