-----------------------------------------------------------------------------------------------------------------
-- Task: My Enterprise > Setup and Maintenance > Setup: Financials > Customer Billing > Manage Transaction Types
-- Report: Manage Transaction Types
-- Data Model: Manage Transaction Types DM
-- Data Set: RA_CUSTOMER_TRX_ALL
-----------------------------------------------------------------------------------------------------------------
select documents.org_id,
       documents.letter,
       documents.branch,
       max(documents.document)
  from (
   select rcta.org_id,
          substr(
             rcta.trx_number,
             1,
             1
          ) letter,
          to_number(ltrim(
             substr(
                rcta.trx_number,
                instr(
                   rcta.trx_number,
                   '-',
                   1,
                   1
                ) + 1,
                instr(
                   rcta.trx_number,
                   '-',
                   1,
                   2
                ) - instr(
                   rcta.trx_number,
                   '-',
                   1,
                   1
                ) - 1
             ),
             '0'
          )) branch,
          to_number(ltrim(
             substr(
                rcta.trx_number,
                instr(
                   rcta.trx_number,
                   '-',
                   1,
                   2
                ) + 1
             ),
             '0'
          )) document
     from ra_customer_trx_all rcta
    where ( rcta.org_id = :pbusinessunit
       or :pbusinessunit is null )
) documents
 group by documents.org_id,
          documents.letter,
          documents.branch