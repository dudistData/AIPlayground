select commitment_key, commitment_id, investor_key,fund_key,strftime(commitment_date,'%Y%m%d')::int as commitment_date_key,amount
from {{ ref('int_commitments') }}
