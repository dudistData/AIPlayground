select entity_key as property_key, period,
    sum(amount) filter(category='revenue') as budgeted_revenue,
    sum(amount) filter(category='opex') as budgeted_operating_expenses
from {{ ref('stg_accounting__monthly_budgets') }}
join {{ ref('stg_accounting__accounts') }} using(account_code)
join {{ ref('int_keys') }} on system_name='accounting' and source_id=property_id
group by entity_key,period
