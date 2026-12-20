select
    nullif(trim(commitment_id::varchar),'') as commitment_id,
    nullif(trim(investor_id::varchar),'') as investor_id,
    nullif(trim(fund_id::varchar),'') as fund_id,
    try_strptime(nullif(trim(commitment_date::varchar),''), ['%Y-%m-%d','%m/%d/%Y'])::date as commitment_date,
    nullif(trim(amount::varchar),'')::decimal(18,2) as amount,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_fund_administration', 'commitments') }}
qualify row_number() over (partition by commitment_id,investor_id,fund_id,commitment_date,amount order by _source_row_number) = 1
