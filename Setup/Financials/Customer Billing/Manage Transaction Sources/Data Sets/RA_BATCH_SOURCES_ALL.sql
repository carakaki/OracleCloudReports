-------------------------------------------------------------------------------------------------------
-- Data Model: XX_AR_CFG_ORIGEN_DE_TRANSACCION
-------------------------------------------------------------------------------------------------------
-- Data Set: RA_BATCH_SOURCES_ALL
-------------------------------------------------------------------------------------------------------
-- SORA-40 ND y NC de intereses - 20200219 - Cristian A. Arakaki - Reporte de orígenes de transacción
-------------------------------------------------------------------------------------------------------
select RBSA.BATCH_SOURCE_ID
, RBSA.BATCH_SOURCE_SEQ_ID
, FSS.SET_NAME
, RBSA.NAME
, RBSA.DESCRIPTION
, RBSA.BATCH_SOURCE_TYPE
, RBSA.STATUS
, RBSA.START_DATE
, RBSA.AUTO_TRX_NUMBERING_FLAG
, RBSA.LAST_BATCH_NUM
, RBSA.DEFAULT_REFERENCE
, RBSA.ATTRIBUTE_CATEGORY
, RBSA.ATTRIBUTE1
, RBSA.GROUPING_RULE_ID
from RA_BATCH_SOURCES_ALL RBSA
, FND_SETID_SETS FSS
where RBSA.SET_ID = FSS.SET_ID
and FSS.LANGUAGE = FSS.SOURCE_LANG