-- Compare market utilization with each unit weighted equally.
select market_name,period,round(100.0*sum(occupied_units)/nullif(sum(rentable_units),0),2) as occupancy_pct
from mart.mart_property_performance group by market_name,period order by period desc,market_name;
