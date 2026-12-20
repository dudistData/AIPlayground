select
    nullif(trim(line_id::varchar),'') as line_id,
    nullif(trim(commitment_id::varchar),'') as commitment_id,
    try_strptime(nullif(trim(call_date::varchar),''), ['%Y-%m-%d','%m/%d/%Y'])::date as call_date,
    try_strptime(nullif(trim(due_date::varchar),''), ['%Y-%m-%d','%m/%d/%Y'])::date as due_date,
    nullif(trim(amount::varchar),'')::decimal(18,2) as amount,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_fund_administration', 'capital_calls') }}
qualify row_number() over (partition by line_id,commitment_id,call_date,due_date,amount order by _source_row_number) = 1
