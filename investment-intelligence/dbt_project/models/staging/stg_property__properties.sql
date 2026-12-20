select
    nullif(trim(property_id::varchar),'') as property_id,
    nullif(trim(property_name::varchar),'') as property_name,
    nullif(trim(market_id::varchar),'') as market_id,
    nullif(trim(manager_id::varchar),'') as manager_id,
    nullif(trim(units::varchar),'')::integer as units,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_property_management', 'properties') }}
qualify row_number() over (partition by property_id,property_name,market_id,manager_id,units order by _source_row_number) = 1
