select
    nullif(trim(investor_id::varchar),'') as investor_id,
    nullif(trim(investor_name::varchar),'') as investor_name,
    nullif(trim(class_id::varchar),'') as class_id,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_crm', 'investors') }}
qualify row_number() over (partition by investor_id,investor_name,class_id order by _source_row_number) = 1
