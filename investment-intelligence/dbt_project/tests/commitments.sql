select * from {{ ref('int_commitments') }} where amount is distinct from crm_amount or commitment_date is distinct from crm_date
or investor_key is distinct from crm_investor_key or fund_key is distinct from crm_fund_key
