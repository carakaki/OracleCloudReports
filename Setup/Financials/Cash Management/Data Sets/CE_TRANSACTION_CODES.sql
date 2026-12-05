-- ---------------------------------------------------------------------
-- Report: XX CE CFG Reglas de Importación Extractos Bancarios
-- Data Model: XX CE CFG Reglas de Importación Extractos Bancarios DM
-- Data Set: CE_TRANSACTION_CODES
-- Manage Bank Statement Transaction Codes (Gestionar códigos de transacción de extracto bancario)
-- ---------------------------------------------------------------------
SELECT
    CTC.TRX_CODE            CTC_TRX_CODE
,   CTC.DESCRIPTION         CTC_DESCRIPTION
,   CTC.DOMAIN              CTC_DOMAIN
,   CTC.FAMILY              CTC_FAMILY
,   CTC.SUB_FAMILY          CTC_SUB_FAMILY
,   FLV_STMT.MEANING        CTC_FLV_TRX_TYPE
,   CTC.LAST_UPDATED_BY     CTC_LAST_UPDATED_BY
,   CTC.LAST_UPDATE_DATE    CTC_LAST_UPDATE_DATE
,   CTC.CREATED_BY          CTC_CREATED_BY
,   CTC.CREATION_DATE       CTC_CREATION_DATE
FROM
    CE_TRANSACTION_CODES    CTC
,   FND_LOOKUP_VALUES       FLV_STMT
WHERE
    FLV_STMT.LOOKUP_TYPE    =   'CE_TRX_TYPE'
AND FLV_STMT.LANGUAGE       =   'US'
AND FLV_STMT.LOOKUP_CODE    =   CTC.TRX_TYPE