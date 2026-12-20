select
    nullif(trim(manager_id::varchar),'') as manager_id,
    nullif(trim(manager_name::varchar),'') as manager_name,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_property_management', 'asset_managers') }}
qualify row_number() over (partition by manager_id,manager_name order by _source_row_number) = 1
