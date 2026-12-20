select md5(opportunity_id) as opportunity_key, opportunity_id,i.entity_key as investor_key,
    f.entity_key as fund_key, strftime(close_date,'%Y%m%d')::int as close_date_key,stage,amount
from {{ ref('stg_crm__opportunities') }}
join {{ ref('int_keys') }} i on i.system_name='crm' and i.source_id=investor_id
join {{ ref('int_keys') }} f on f.system_name='crm' and f.source_id=fund_id
