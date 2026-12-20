select entity_key as property_key, canonical_id as property_id, property_name, street,
    md5(market_id) as market_key, md5(manager_id) as asset_manager_key, units
from {{ ref('stg_property__properties') }} join {{ ref('stg_property__addresses') }} using(property_id)
join {{ ref('int_keys') }} on system_name='pm' and source_id=property_id
