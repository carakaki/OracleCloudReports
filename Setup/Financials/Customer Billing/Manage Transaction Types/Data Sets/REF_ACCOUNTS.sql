---------------------------------------------------------------------------------------
-- Data Model: XX_AR_CFG_TIPOS_DE_TRANSACCION
-- Data Set: REF_ACCOUNTS
---------------------------------------------------------------------------------------
-- SORA-1000 - Dar de alta tipo de transaccion - Cristian A. Arakaki - 2020-06-18
-- Combinación contable
---------------------------------------------------------------------------------------
-- SORA-1020 - Garcia Eduardo Jose - 2020-07-22
-- + SELECT -- BUSINESS_UNIT
---------------------------------------------------------------------------------------
select RCTTA.CUST_TRX_TYPE_SEQ_ID
, GL.NAME as GL_LIBRO
, GCC.SEGMENT1 || '-' || GCC.SEGMENT2 || '-' || GCC.SEGMENT3 || '-' || GCC.SEGMENT4 || '-' || GCC.SEGMENT5 || '-' || GCC.SEGMENT6 || '-' || GCC.SEGMENT7 || '-' || GCC.SEGMENT8 || '-' || GCC.SEGMENT9 || '-' || GCC.SEGMENT10 as GL_ACCT_RECEIVABLES
, FFVV.DESCRIPTION
, FFVV.ENABLED_FLAG
----> SORA-1020 - Garcia Eduardo Jose - 2020-07-22
, HOU.NAME BUSINESS_UNIT
--<-- SORA-1020 - Garcia Eduardo Jose - 2020-07-22
from RA_CUST_TRX_TYPES_ALL RCTTA
, AR_REF_ACCOUNTS_ALL ARAA
, GL_LEDGERS GL
, GL_CODE_COMBINATIONS GCC
, FND_FLEX_VALUES_VL FFVV
----> SORA-1020 - Garcia Eduardo Jose - 2020-07-22
, HR_OPERATING_UNITS HOU
--<-- SORA-1020 - Garcia Eduardo Jose - 2020-07-22
where ARAA.SOURCE_REF_TABLE (+) = 'RA_CUST_TRX_TYPES_ALL'
and RCTTA.CUST_TRX_TYPE_SEQ_ID = ARAA.SOURCE_REF_ACCOUNT_ID (+)
and ARAA.LEDGER_ID = GL.LEDGER_ID
and ARAA.REC_CCID = GCC.CODE_COMBINATION_ID
and GCC.SEGMENT2 = FFVV.FLEX_VALUE
and FFVV.VALUE_CATEGORY = 'Cuenta CONSULTATIO'
----> SORA-1020 - Garcia Eduardo Jose - 2020-07-22
and HOU.ORGANIZATION_ID = ARAA.BU_ID
--<-- SORA-1020 - Garcia Eduardo Jose - 2020-07-22