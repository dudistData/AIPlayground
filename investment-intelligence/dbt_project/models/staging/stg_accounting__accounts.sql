select
    nullif(trim(account_code::varchar),'') as account_code,
    nullif(trim(account_name::varchar),'') as account_name,
    nullif(trim(category::varchar),'') as category,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_accounting', 'accounts') }}
qualify row_number() over (partition by account_code,account_name,category order by _source_row_number) = 1
