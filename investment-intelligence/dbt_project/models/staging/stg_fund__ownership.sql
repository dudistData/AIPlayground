select
    nullif(trim(property_id::varchar),'') as property_id,
    nullif(trim(fund_id::varchar),'') as fund_id,
    try_strptime(nullif(trim(start_date::varchar),''), ['%Y-%m-%d','%m/%d/%Y'])::date as start_date,
    try_strptime(nullif(trim(end_date::varchar),''), ['%Y-%m-%d','%m/%d/%Y'])::date as end_date,
    nullif(trim(ownership_pct::varchar),'')::decimal(18,2) as ownership_pct,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_fund_administration', 'ownership') }}
qualify row_number() over (partition by property_id,fund_id,start_date,end_date,ownership_pct order by _source_row_number) = 1
