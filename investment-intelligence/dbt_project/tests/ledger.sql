with g as (
select property_key,month_end as period,
 sum(case when category='revenue' then credit-debit else 0 end) rev,
 sum(case when category='opex' then debit-credit else 0 end) expected_cost,
 sum(case when category in ('revenue','opex') then credit-debit else 0 end) expected
from {{ ref('fact_general_ledger') }} join {{ ref('dim_date') }} on posting_date_key=date_key join {{ ref('dim_account') }} using(account_key)
group by property_key,month_end)
select * from g full join {{ ref('fact_property_monthly') }} using(property_key,period)
where rev is distinct from operating_revenue or expected_cost is distinct from operating_expenses or expected is distinct from noi
