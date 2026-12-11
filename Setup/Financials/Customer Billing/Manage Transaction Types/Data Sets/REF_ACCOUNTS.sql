-----------------------------------------------------------------------------------------------------------------
-- Task: My Enterprise > Setup and Maintenance > Setup: Financials > Customer Billing > Manage Transaction Types
-- Report: Manage Transaction Types
-- Data Model: Manage Transaction Types DM
-- Data Set: REF_ACCOUNTS
---------------------------------------------------------------------------------------
select araa.source_ref_account_id,
       hou.name business_unit,
       gl.name ledger_name,
       gcc.concatenated_segments as gl_acct_receivables,
       gcc.segment2
  from ar_ref_accounts_all araa,
       gl_ledgers gl,
       gl_code_combinations gcc,
       hr_operating_units hou
 where araa.source_ref_table (+) = 'RA_CUST_TRX_TYPES_ALL'
   and araa.ledger_id = gl.ledger_id
   and araa.rec_ccid = gcc.code_combination_id
   and hou.organization_id = araa.bu_id
   and hou.organization_id = :pbusinessunit