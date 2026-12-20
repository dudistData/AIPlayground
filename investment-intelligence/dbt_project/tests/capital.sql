select * from {{ ref('mart_investor_commitments') }} where contributed>called or called>committed or distributed<0
