select * from (select period,sum(noi) as actual,sum(occupied_units)/nullif(sum(rentable_units),0) as weighted
from {{ ref('fact_property_monthly') }} group by period)
full join {{ ref('mart_portfolio_overview') }} using(period)
where actual is distinct from noi or weighted is distinct from occupancy
