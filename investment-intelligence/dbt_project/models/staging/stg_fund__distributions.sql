select
    nullif(trim(distribution_id::varchar),'') as distribution_id,
    nullif(trim(commitment_id::varchar),'') as commitment_id,
    try_strptime(nullif(trim(distribution_date::varchar),''), ['%Y-%m-%d','%m/%d/%Y'])::date as distribution_date,
    nullif(trim(amount::varchar),'')::decimal(18,2) as amount,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_fund_administration', 'distributions') }}
qualify row_number() over (partition by distribution_id,commitment_id,distribution_date,amount order by _source_row_number) = 1
