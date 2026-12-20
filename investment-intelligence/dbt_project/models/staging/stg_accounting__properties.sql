select
    nullif(trim(property_id::varchar),'') as property_id,
    nullif(trim(property_name::varchar),'') as property_name,
    nullif(trim(street::varchar),'') as street,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_accounting', 'properties') }}
qualify row_number() over (partition by property_id,property_name,street order by _source_row_number) = 1
