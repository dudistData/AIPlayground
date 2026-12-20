select a.entity_key as investor_key,a.canonical_id as investor_id,legal_name, investor_name,classification
from {{ ref('stg_fund__investors') }} f
join {{ ref('int_keys') }} a on a.system_name='admin' and a.source_id=f.investor_id
join {{ ref('int_keys') }} b on b.system_name='crm' and a.entity_key=b.entity_key
join {{ ref('stg_crm__investors') }} c on c.investor_id=b.source_id
join {{ ref('stg_crm__classifications') }} using(class_id)
