select
    nullif(trim(property_id::varchar),'') as property_id,
    nullif(trim(street::varchar),'') as street,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_property_management', 'addresses') }}
qualify row_number() over (partition by property_id,street order by _source_row_number) = 1
