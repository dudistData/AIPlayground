with events as (
    select investor_key,fund_key,amount,0 as kind from {{ ref('fact_investor_commitment') }}
    union all
    select investor_key,fund_key,amount,1 as kind from {{ ref('fact_capital_call') }}
    union all
    select investor_key,fund_key,amount,2 as kind from {{ ref('fact_investor_contribution') }}
    union all
    select investor_key,fund_key,amount,3 as kind from {{ ref('fact_investor_distribution') }}
)
select investor_key,fund_key,legal_name,fund_name,
    sum(case when kind=0 then amount else 0 end) as committed,
    sum(case when kind=1 then amount else 0 end) as called,
    sum(case when kind=2 then amount else 0 end) as contributed,
    sum(case when kind=3 then amount else 0 end) as distributed
from events join {{ ref('dim_investor') }} using(investor_key) join {{ ref('dim_fund') }} using(fund_key)
group by investor_key,fund_key,legal_name,fund_name
