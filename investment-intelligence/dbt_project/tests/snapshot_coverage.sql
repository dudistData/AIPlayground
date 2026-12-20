select * from {{ ref('stg_property__occupancy') }} o
left join {{ ref('int_keys') }} k on k.system_name='pm' and k.source_id=o.property_id
left join {{ ref('fact_property_monthly') }} f on f.property_key=k.entity_key and f.period=o.snapshot_date
where f.property_key is null or o.occupied_units is distinct from f.occupied_units or o.rentable_units is distinct from f.rentable_units
