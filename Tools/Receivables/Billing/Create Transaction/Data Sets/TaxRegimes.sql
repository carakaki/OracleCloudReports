-------------------------------------------------------------------------------------------------------------
-- Oracle Cloud Applications BI Publisher Report
-- Description: BI Publisher reports with Setup and Maintenance data for Support and Documentation purposes. 
-- Version: 26D
-------------------------------------------------------------------------------------------------------------
-- Updated by: https://github.com/carakaki - https://www.linkedin.com/in/cristian-arakaki/
-- Last update: 2026-12-05
-------------------------------------------------------------------------------------------------------------
-- Task: Receivables > Billing > Create Transaction
-- Report: Create Transaction
-- Data Model: Create Transaction DM
-- Data Set: TaxRegimes
-------------------------------------------------------------------------------------------------------------
select zrt.tax_regime_name,
       zrb.tax_regime_code,
       zrb.country_code
  from zx_regimes_b zrb,
       zx_regimes_tl zrt
 where zrb.tax_regime_id = zrt.tax_regime_id
   and zrt.language = zrt.source_lang
   and sysdate between coalesce(
   zrb.effective_from,
   to_date('1951-01-01',
         'YYYY-MM-DD')
) and coalesce(
   zrb.effective_to,
   to_date('4712-12-31',
         'YYYY-MM-DD')
)