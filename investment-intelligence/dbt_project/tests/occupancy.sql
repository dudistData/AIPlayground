select * from {{ ref('fact_property_monthly') }} where occupied_units not between 0 and rentable_units or rentable_units<0
or period<>last_day(period) or noi<>operating_revenue-operating_expenses or noi_variance<>noi-budgeted_noi
or budgeted_noi<>budgeted_revenue-budgeted_operating_expenses
