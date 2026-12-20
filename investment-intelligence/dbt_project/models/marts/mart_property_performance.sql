select a.*,property_id,property_name,market_name,manager_name,fund_name
from {{ ref('fact_property_monthly') }} a join {{ ref('dim_property') }} using(property_key)
join {{ ref('dim_market') }} using(market_key) join {{ ref('dim_asset_manager') }} using(asset_manager_key)
join {{ ref('dim_fund') }} using(fund_key)
