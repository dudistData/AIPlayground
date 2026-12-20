select fund_key,fund_name,period,
    sum(operating_revenue) as operating_revenue,
    sum(operating_expenses) as operating_expenses,
    sum(noi) as noi,
    sum(budgeted_revenue) as budgeted_revenue,
    sum(budgeted_operating_expenses) as budgeted_operating_expenses,
    sum(budgeted_noi) as budgeted_noi,
    sum(noi_variance) as noi_variance,
    sum(capital_expenditures) as capital_expenditures,
    sum(financing_expenses) as financing_expenses,
    sum(other_expenses) as other_expenses,
    sum(occupied_units) as occupied_units,
    sum(rentable_units) as rentable_units
from {{ ref('mart_property_performance') }} group by fund_key,fund_name,period
