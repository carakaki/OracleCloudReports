-- -----------------------------------------
-- Data Model: XX_AR_CFG_LINEAS_DE_NOTA
-- Data Set: REF_ACCOUNTS
-- -----------------------------------------
SELECT
    AMLAB.MEMO_LINE_SEQ_ID
,   GL.NAME                                                                                                                                                                                                                                                                     AS  GL_LIBRO
,   GCC.SEGMENT1    ||  '-' ||  GCC.SEGMENT2    ||  '-' ||  GCC.SEGMENT3    ||  '-' ||  GCC.SEGMENT4    ||  '-' ||  GCC.SEGMENT5    ||  '-' ||  GCC.SEGMENT6    ||  '-' ||  GCC.SEGMENT7    ||  '-' ||  GCC.SEGMENT8    ||  '-' ||  GCC.SEGMENT9    ||  '-' ||  GCC.SEGMENT10   AS  GL_ACCT_REVENUE
,   FFVV.DESCRIPTION
,   FFVV.ENABLED_FLAG
FROM
    AR_MEMO_LINES_ALL_B     AMLAB
,   AR_REF_ACCOUNTS_ALL     ARAA
,   GL_LEDGERS              GL
,   GL_CODE_COMBINATIONS    GCC
,   FND_FLEX_VALUES_VL      FFVV
WHERE
    ARAA.SOURCE_REF_TABLE(+)    =   'AR_MEMO_LINES_ALL_B'
AND AMLAB.MEMO_LINE_SEQ_ID      =   ARAA.SOURCE_REF_ACCOUNT_ID(+)
AND ARAA.LEDGER_ID              =   GL.LEDGER_ID
AND ARAA.REV_CCID               =   GCC.CODE_COMBINATION_ID
AND GCC.SEGMENT2                =   FFVV.FLEX_VALUE
AND FFVV.VALUE_CATEGORY         =   'Cuenta CONSULTATIO'