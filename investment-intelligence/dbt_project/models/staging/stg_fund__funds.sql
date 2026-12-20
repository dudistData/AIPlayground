select
    nullif(trim(fund_id::varchar),'') as fund_id,
    nullif(trim(fund_name::varchar),'') as fund_name,
    nullif(trim(strategy::varchar),'') as strategy,
    nullif(trim(vintage::varchar),'')::integer as vintage,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_fund_administration', 'funds') }}
qualify row_number() over (partition by fund_id,fund_name,strategy,vintage order by _source_row_number) = 1
