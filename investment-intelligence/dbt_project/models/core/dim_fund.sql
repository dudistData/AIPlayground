select entity_key as fund_key,canonical_id as fund_id,fund_name,strategy,vintage
from {{ ref('stg_fund__funds') }} join {{ ref('int_keys') }} on system_name='admin' and source_id=fund_id
