-- ---------------------------------------------------------------------
-- Report: XX CE CFG Reglas de Importación Extractos Bancarios
-- Data Model: XX CE CFG Reglas de Importación Extractos Bancarios DM
-- Data Set: CE_JE_MAPPINGS
-- Manage Bank Statement Transaction Creation Rules (Gestionar reglas de creación de transacción de extracto bancario)
-- ---------------------------------------------------------------------
SELECT
-- ------------------------------------------
-- Transaction Creation Rule
-- ------------------------------------------
    CJM.RULE_NAME   CJM_RULE_NAME
,   XEP.NAME        CJM_LE_NAME
,   CJM.ACTIVE_FLAG CJM_ACTIVE_FLAG
,   CJM.DESCRIPTION CJM_DESCRIPTION
-- ------------------------------------------
-- Statement Line Identification Criteria
-- ------------------------------------------
,   (
        SELECT
            FLV_STMT.MEANING
        FROM
            FND_LOOKUP_VALUES   FLV_STMT
        WHERE
            FLV_STMT.LOOKUP_TYPE    =   'CE_TRX_TYPE'
        AND FLV_STMT.LANGUAGE       =   'US'
        AND FLV_STMT.LOOKUP_CODE    =   CJM.STMT_TRX_TYPE
    )
    CJM_STMT_TRX_TYPE
,   CTC.TRX_CODE            CJM_TRX_CODE
-- Field that will be used to search the statement line. Additional Entry Information
,   CJM.SEARCH_FIELD        CJM_SEARCH_FIELD
,   CJM.SEARCH_STRING_TXT   CJM_SEARCH_STRING_TXT
-- ------------------------------------------
-- Transaction Details
-- ------------------------------------------
,   (
        SELECT
            FLV_BANK.MEANING
        FROM
            FND_LOOKUP_VALUES   FLV_BANK
        WHERE
            FLV_BANK.LOOKUP_TYPE    =   'CE_TRX_TYPE'
        AND FLV_BANK.LANGUAGE       =   'US'
        AND FLV_BANK.LOOKUP_CODE    =   CJM.BANK_TRX_TYPE
    )
    CJM_BANK_TRX_TYPE
,   BU.BU_NAME                                                                                                                                                                                                                                                                                                                  CJM_BU_NAME
,   CJM.ACCOUNTING_FLAG                                                                                                                                                                                                                                                                                                         CJM_ACCOUNTING_FLAG
,   (GCC_CASH.SEGMENT1  ||  '-' ||  GCC_CASH.SEGMENT2   ||  '-' ||  GCC_CASH.SEGMENT3   ||  '-' ||  GCC_CASH.SEGMENT4   ||  '-' ||  GCC_CASH.SEGMENT5   ||  '-' ||  GCC_CASH.SEGMENT6   ||  '-' ||  GCC_CASH.SEGMENT7   ||  '-' ||  GCC_CASH.SEGMENT8   ||  '-' ||  GCC_CASH.SEGMENT9   ||  '-' ||  GCC_CASH.SEGMENT10)         CJM_CASH
,   (GCC_OFFSET.SEGMENT1    ||  '-' ||  GCC_OFFSET.SEGMENT2 ||  '-' ||  GCC_OFFSET.SEGMENT3 ||  '-' ||  GCC_OFFSET.SEGMENT4 ||  '-' ||  GCC_OFFSET.SEGMENT5 ||  '-' ||  GCC_OFFSET.SEGMENT6 ||  '-' ||  GCC_OFFSET.SEGMENT7 ||  '-' ||  GCC_OFFSET.SEGMENT8 ||  '-' ||  GCC_OFFSET.SEGMENT9 ||  '-' ||  GCC_OFFSET.SEGMENT10)   CJM_OFFSET
,   (
        SELECT
            FVT.DESCRIPTION
        FROM
            FND_FLEX_VALUE_SETS FVS
        ,   FND_FLEX_VALUES     FV
        ,   FND_FLEX_VALUES_TL  FVT
        WHERE
            1                       =   1
        AND FVS.FLEX_VALUE_SET_ID   =   FV.FLEX_VALUE_SET_ID
        AND FVT.FLEX_VALUE_ID       =   FV.FLEX_VALUE_ID
        AND FVT.LANGUAGE            =   'E'
        AND FVS.FLEX_VALUE_SET_NAME =   'Cuenta CONSULTATIO'
        AND FV.FLEX_VALUE           =   GCC_OFFSET.SEGMENT2
    )                                                                                                                                                                                                                                                                                                                           CJM_OFFSET_CUENTA
,   CJM.LAST_UPDATED_BY     CJM_LAST_UPDATED_BY
,   CJM.LAST_UPDATE_DATE    CJM_LAST_UPDATE_DATE
,   CJM.CREATED_BY          CJM_CREATED_BY
,   CJM.CREATION_DATE       CJM_CREATION_DATE
FROM
    CE_JE_MAPPINGS              CJM
,   XLE_ENTITY_PROFILES         XEP
,   FUN_ALL_BUSINESS_UNITS_V    BU
,   GL_CODE_COMBINATIONS        GCC_CASH
,   GL_CODE_COMBINATIONS        GCC_OFFSET
,   CE_TRANSACTION_CODES        CTC 
WHERE   CJM.BUSINESS_UNIT_ID    =   BU.BU_ID
AND CJM.LEGAL_ENTITY_ID     =   XEP.LEGAL_ENTITY_ID
AND CJM.GL_CASH_CCID        =   GCC_CASH.CODE_COMBINATION_ID(+)
AND CJM.GL_OFFSET_CCID      =   GCC_OFFSET.CODE_COMBINATION_ID(+)
AND CJM.TRX_CODE_ID         =   CTC.TRANSACTION_CODE_ID(+)
AND XEP.LEGAL_ENTITY_ID     IN  (:pLegalEntities)
AND CJM.ACTIVE_FLAG         =   :pActivo