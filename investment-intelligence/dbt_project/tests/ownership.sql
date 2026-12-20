select * from {{ ref('bridge_fund_property') }} where ownership_pct<>100 or end_date<start_date
union all
select * from {{ ref('bridge_fund_property') }}
qualify lag(end_date) over(partition by property_key order by start_date)>=start_date
