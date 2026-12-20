select system_name,source_id from {{ ref('int_keys') }} group by all having count(*)<>1
union all
select system_name,canonical_id from {{ ref('int_keys') }} group by all having count(*)<>1
