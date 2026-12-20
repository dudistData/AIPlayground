select md5(market_id) as market_key, market_id, market_name,state_code from {{ ref('stg_property__markets') }}
