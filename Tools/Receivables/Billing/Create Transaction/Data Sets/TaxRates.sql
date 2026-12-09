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
-- Data Set: TaxRates
-------------------------------------------------------------------------------------------------------------
select zrb.tax_regime_code,
       zrb.tax,
       zrb.tax_rate_code,
       zrb.rate_type_code,
       zrb.percentage_rate,
       zrb.inclusive_tax_flag,
       zrb.tax_inclusive_override_flag
  from zx_rates_b zrb
 where zrb.active_flag = 'Y'
   and sysdate between coalesce(
   zrb.effective_from,
   to_date('1951-01-01',
         'YYYY-MM-DD')
) and coalesce(
   zrb.effective_to,
   to_date('4712-12-31',
         'YYYY-MM-DD')
)