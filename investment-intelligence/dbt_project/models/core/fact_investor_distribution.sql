select md5(distribution_id) as distribution_key,distribution_id,commitment_key,investor_key,fund_key,
    strftime(distribution_date,'%Y%m%d')::int as distribution_date_key,d.amount
from {{ ref('stg_fund__distributions') }} d join {{ ref('int_commitments') }} using(commitment_id)
