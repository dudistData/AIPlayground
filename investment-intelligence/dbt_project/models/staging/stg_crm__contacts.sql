select
    nullif(trim(contact_id::varchar),'') as contact_id,
    nullif(trim(investor_id::varchar),'') as investor_id,
    nullif(trim(contact_name::varchar),'') as contact_name,
    nullif(trim(email::varchar),'') as email,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_crm', 'contacts') }}
qualify row_number() over (partition by contact_id,investor_id,contact_name,email order by _source_row_number) = 1
