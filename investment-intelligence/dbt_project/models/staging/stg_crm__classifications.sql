select
    nullif(trim(class_id::varchar),'') as class_id,
    nullif(trim(classification::varchar),'') as classification,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_crm', 'classifications') }}
qualify row_number() over (partition by class_id,classification order by _source_row_number) = 1
