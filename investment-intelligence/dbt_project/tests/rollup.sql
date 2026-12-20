with p as (select fund_key,period,sum(noi) actual from {{ ref('fact_property_monthly') }} group by fund_key,period)
select * from p full join {{ ref('mart_fund_performance') }} using(fund_key,period) where actual is distinct from noi
