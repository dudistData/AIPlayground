select 'commitments' as stream where (select sum(amount) from {{ ref('stg_fund__commitments') }}) is distinct from (select sum(amount) from {{ ref('fact_investor_commitment') }})
or (select sum(amount) from {{ ref('fact_investor_commitment') }}) is distinct from (select sum(committed) from {{ ref('mart_investor_commitments') }})
union all
select 'capital_calls' as stream where (select sum(amount) from {{ ref('stg_fund__capital_calls') }}) is distinct from (select sum(amount) from {{ ref('fact_capital_call') }})
or (select sum(amount) from {{ ref('fact_capital_call') }}) is distinct from (select sum(called) from {{ ref('mart_investor_commitments') }})
union all
select 'contributions' as stream where (select sum(amount) from {{ ref('stg_fund__contributions') }}) is distinct from (select sum(amount) from {{ ref('fact_investor_contribution') }})
or (select sum(amount) from {{ ref('fact_investor_contribution') }}) is distinct from (select sum(contributed) from {{ ref('mart_investor_commitments') }})
union all
select 'distributions' as stream where (select sum(amount) from {{ ref('stg_fund__distributions') }}) is distinct from (select sum(amount) from {{ ref('fact_investor_distribution') }})
or (select sum(amount) from {{ ref('fact_investor_distribution') }}) is distinct from (select sum(distributed) from {{ ref('mart_investor_commitments') }})
