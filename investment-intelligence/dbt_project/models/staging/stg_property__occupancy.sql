select
    nullif(trim(property_id::varchar),'') as property_id,
    try_strptime(nullif(trim(snapshot_date::varchar),''), ['%Y-%m-%d','%m/%d/%Y'])::date as snapshot_date,
    nullif(trim(occupied_units::varchar),'')::integer as occupied_units,
    nullif(trim(rentable_units::varchar),'')::integer as rentable_units,
    nullif(trim(monthly_rent::varchar),'')::decimal(18,2) as monthly_rent,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_property_management', 'occupancy') }}
qualify row_number() over (partition by property_id,snapshot_date,occupied_units,rentable_units,monthly_rent order by _source_row_number) = 1
