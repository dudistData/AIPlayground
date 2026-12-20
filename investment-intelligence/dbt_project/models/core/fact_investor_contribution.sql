select md5(payment_id) as contribution_key,payment_id,call_line_key,commitment_key,investor_key,fund_key,
    strftime(payment_date,'%Y%m%d')::int as payment_date_key,p.amount
from {{ ref('stg_fund__contributions') }} p join {{ ref('fact_capital_call') }} using(line_id)
