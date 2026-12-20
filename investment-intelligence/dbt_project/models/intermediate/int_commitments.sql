select a.*, k.entity_key as commitment_key,i.entity_key as investor_key,f.entity_key as fund_key,
    c.amount as crm_amount,c.commitment_date as crm_date,
    ci.entity_key as crm_investor_key, cf.entity_key as crm_fund_key
from {{ ref('stg_fund__commitments') }} a
left join {{ ref('int_keys') }} k on k.system_name='admin' and k.source_id=a.commitment_id
left join {{ ref('int_keys') }} i on i.system_name='admin' and i.source_id=a.investor_id
left join {{ ref('int_keys') }} f on f.system_name='admin' and f.source_id=a.fund_id
left join {{ ref('int_keys') }} ck on ck.system_name='crm' and ck.entity_key=k.entity_key
left join {{ ref('stg_crm__commitments') }} c on c.commitment_id=ck.source_id
left join {{ ref('int_keys') }} ci on ci.system_name='crm' and ci.source_id=c.investor_id
left join {{ ref('int_keys') }} cf on cf.system_name='crm' and cf.source_id=c.fund_id
