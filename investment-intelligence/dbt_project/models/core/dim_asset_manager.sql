select md5(manager_id) as asset_manager_key, manager_id,manager_name from {{ ref('stg_property__asset_managers') }}
