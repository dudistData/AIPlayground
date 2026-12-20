select
    nullif(trim(investor_id::varchar),'') as investor_id,
    nullif(trim(legal_name::varchar),'') as legal_name,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_fund_administration', 'investors') }}
qualify row_number() over (partition by investor_id,legal_name order by _source_row_number) = 1
