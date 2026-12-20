select o.*,legal_name,fund_name from {{ ref('fact_fundraising_opportunity') }} o
join {{ ref('dim_investor') }} using(investor_key) join {{ ref('dim_fund') }} using(fund_key)
