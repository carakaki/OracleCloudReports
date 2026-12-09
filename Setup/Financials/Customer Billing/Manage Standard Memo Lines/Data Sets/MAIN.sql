-- -----------------------------------------
-- Data Model: XX_AR_CFG_LINEAS_DE_NOTA
-- Data Set: MAIN
-- -----------------------------------------
SELECT
    FSS.SET_NAME
,   AMLAT.NAME                      AS  ML_NAME
,   AMLAT.DESCRIPTION               AS  ML_DESCR
,   AMLAB.LINE_TYPE
,   DECODE((
    SELECT
        'A'
    FROM
        DUAL
    WHERE
        SYSDATE BETWEEN AMLAB.EFFECTIVE_START_DATE  AND AMLAB.EFFECTIVE_END_DATE
    UNION
    SELECT
        'I'
    FROM
        DUAL
    WHERE
        NOT SYSDATE BETWEEN AMLAB.EFFECTIVE_START_DATE  AND AMLAB.EFFECTIVE_END_DATE
), 'A', 'Activo', 'Inactivo')           ESTADO
,   AMLAB.EFFECTIVE_START_DATE
,   AMLAB.EFFECTIVE_END_DATE
,   AMLAB.TAX_PRODUCT_CATEGORY
,   AMLAB.MEMO_LINE_SEQ_ID
FROM
    AR_MEMO_LINES_ALL_B     AMLAB
,   FND_SETID_SETS          FSS
,   AR_MEMO_LINES_ALL_TL    AMLAT
WHERE
    AMLAB.SET_ID        =   FSS.SET_ID
AND AMLAB.MEMO_LINE_ID  =   AMLAT.MEMO_LINE_ID
AND AMLAB.SET_ID        =   AMLAT.SET_ID
AND AMLAT.LANGUAGE      =   :pLanguageCd
AND FSS.LANGUAGE        =   :pLanguageCd
AND (
        (
            'A'     IN      (:pEstado)
        AND SYSDATE BETWEEN AMLAB.EFFECTIVE_START_DATE  AND AMLAB.EFFECTIVE_END_DATE
        )
    OR  (
            'I'         IN      (:pEstado)
        AND NOT SYSDATE BETWEEN AMLAB.EFFECTIVE_START_DATE  AND AMLAB.EFFECTIVE_END_DATE
        )
    )