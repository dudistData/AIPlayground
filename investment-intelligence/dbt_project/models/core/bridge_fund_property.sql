select md5(p.entity_key||f.entity_key||start_date::varchar) as fund_property_key,
    p.entity_key as property_key, f.entity_key as fund_key,start_date,end_date,ownership_pct
from {{ ref('stg_fund__ownership') }}
join {{ ref('int_keys') }} p on p.system_name='admin' and p.source_id=property_id
join {{ ref('int_keys') }} f on f.system_name='admin' and f.source_id=fund_id
