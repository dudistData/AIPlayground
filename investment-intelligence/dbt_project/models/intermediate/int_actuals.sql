select property_key, period,
    sum(case when category='revenue' then amount else 0 end) as operating_revenue,
    sum(case when category='opex' then amount else 0 end) as operating_expenses,
    sum(case when category='capex' then amount else 0 end) as capital_expenditures,
    sum(case when category='financing' then amount else 0 end) as financing_expenses,
    sum(case when category='other' then amount else 0 end) as other_expenses
from {{ ref('int_gl_classified') }} where reason is null group by property_key, period
