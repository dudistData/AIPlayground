select 'bridge_fund_property' as model from {{ ref('bridge_fund_property') }} group by property_key,start_date having count(*)>1
union all
select 'fact_property_monthly' as model from {{ ref('fact_property_monthly') }} group by property_key,period having count(*)>1
union all
select 'mart_fund_performance' as model from {{ ref('mart_fund_performance') }} group by fund_key,period having count(*)>1
union all
select 'mart_investor_commitments' as model from {{ ref('mart_investor_commitments') }} group by investor_key,fund_key having count(*)>1
