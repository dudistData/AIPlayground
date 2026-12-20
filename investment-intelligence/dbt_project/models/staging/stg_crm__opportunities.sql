select
    nullif(trim(opportunity_id::varchar),'') as opportunity_id,
    nullif(trim(investor_id::varchar),'') as investor_id,
    nullif(trim(fund_id::varchar),'') as fund_id,
    nullif(trim(stage::varchar),'') as stage,
    nullif(trim(amount::varchar),'')::decimal(18,2) as amount,
    try_strptime(nullif(trim(close_date::varchar),''), ['%Y-%m-%d','%m/%d/%Y'])::date as close_date,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_crm', 'opportunities') }}
qualify row_number() over (partition by opportunity_id,investor_id,fund_id,stage,amount,close_date order by _source_row_number) = 1
