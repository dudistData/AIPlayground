select
    nullif(trim(market_id::varchar),'') as market_id,
    nullif(trim(market_name::varchar),'') as market_name,
    nullif(trim(state_code::varchar),'') as state_code,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_property_management', 'markets') }}
qualify row_number() over (partition by market_id,market_name,state_code order by _source_row_number) = 1
