select *, md5(canonical_id) as entity_key from {{ ref('stg_reference__crosswalk') }}
