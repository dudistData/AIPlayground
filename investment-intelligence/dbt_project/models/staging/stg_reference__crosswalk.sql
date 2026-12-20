select
    nullif(trim(entity::varchar),'') as entity,
    nullif(trim(system_name::varchar),'') as system_name,
    nullif(trim(source_id::varchar),'') as source_id,
    nullif(trim(canonical_id::varchar),'') as canonical_id,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_reference', 'crosswalk') }}
qualify row_number() over (partition by entity,system_name,source_id,canonical_id order by _source_row_number) = 1
