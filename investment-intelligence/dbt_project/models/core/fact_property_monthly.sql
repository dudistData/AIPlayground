select md5(a.property_key||period::varchar) as property_month_key, a.property_key, fund_key,
    strftime(period,'%Y%m%d')::int as reporting_date_key,period, operating_revenue,operating_expenses,
    operating_revenue-operating_expenses as noi,budgeted_revenue,budgeted_operating_expenses,
    budgeted_revenue-budgeted_operating_expenses as budgeted_noi, noi-budgeted_noi as noi_variance,
    capital_expenditures,financing_expenses,other_expenses, occupied_units,rentable_units
from {{ ref('int_actuals') }} a
join {{ ref('int_budget') }} using(property_key,period)
join {{ ref('int_keys') }} k on k.entity_key=a.property_key and system_name='pm'
join {{ ref('stg_property__occupancy') }} o on o.property_id=k.source_id and snapshot_date=period
join {{ ref('bridge_fund_property') }} b on b.property_key=a.property_key and period between start_date and end_date
