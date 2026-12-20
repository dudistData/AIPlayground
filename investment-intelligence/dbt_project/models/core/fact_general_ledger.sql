select md5(transaction_id) as transaction_key,transaction_id,property_key,account_key,
    strftime(posting_date,'%Y%m%d')::int as posting_date_key, debit,credit,amount
from {{ ref('int_gl_classified') }} where reason is null
