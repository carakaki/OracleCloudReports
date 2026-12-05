-- ---------------------------------------------------------------------
-- Report: XX CE CFG Reglas de Importación Extractos Bancarios
-- Data Model: XX CE CFG Reglas de Importación Extractos Bancarios DM
-- Data Set: CE_ACCT_TRX_CREAT_RULES
-- Manage Bank Accounts (Gestionar cuentas bancarias)
-- ---------------------------------------------------------------------
SELECT
    CBA.BANK_ACCOUNT_ID
,   CATCR.SEQUENCE_NUMBER
,   CJM.RULE_NAME
,   CJM.DESCRIPTION
FROM
    CE_BANK_ACCOUNTS        CBA
,   CE_ACCT_TRX_CREAT_RULES CATCR
,   CE_JE_MAPPINGS          CJM WHERE   CBA.BANK_ACCOUNT_ID     =   CATCR.BANK_ACCOUNT_ID(+)
AND CATCR.JE_MAPPING_ID                                         =   CJM.JE_MAPPING_ID
ORDER BY
    CATCR.SEQUENCE_NUMBER