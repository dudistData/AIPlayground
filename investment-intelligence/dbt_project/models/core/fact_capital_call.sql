select md5(line_id) as call_line_key,line_id,commitment_key,investor_key,fund_key,
    strftime(call_date,'%Y%m%d')::int as call_date_key,strftime(due_date,'%Y%m%d')::int as due_date_key,c.amount
from {{ ref('stg_fund__capital_calls') }} c join {{ ref('int_commitments') }} using(commitment_id)
