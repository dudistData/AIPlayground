select
    nullif(trim(payment_id::varchar),'') as payment_id,
    nullif(trim(line_id::varchar),'') as line_id,
    try_strptime(nullif(trim(payment_date::varchar),''), ['%Y-%m-%d','%m/%d/%Y'])::date as payment_date,
    nullif(trim(amount::varchar),'')::decimal(18,2) as amount,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_fund_administration', 'contributions') }}
qualify row_number() over (partition by payment_id,line_id,payment_date,amount order by _source_row_number) = 1
