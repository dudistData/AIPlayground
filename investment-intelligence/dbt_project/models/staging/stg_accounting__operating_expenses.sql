select
    nullif(trim(property_id::varchar),'') as property_id,
    nullif(trim(account_code::varchar),'') as account_code,
    try_strptime(nullif(trim(period::varchar),''), ['%Y-%m-%d','%m/%d/%Y'])::date as period,
    nullif(trim(amount::varchar),'')::decimal(18,2) as amount,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_accounting', 'operating_expenses') }}
qualify row_number() over (partition by property_id,account_code,period,amount order by _source_row_number) = 1
