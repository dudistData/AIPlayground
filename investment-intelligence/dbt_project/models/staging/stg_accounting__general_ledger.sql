select
    nullif(trim(transaction_id::varchar),'') as transaction_id,
    nullif(trim(property_id::varchar),'') as property_id,
    nullif(trim(account_code::varchar),'') as account_code,
    try_strptime(nullif(trim(posting_date::varchar),''), ['%Y-%m-%d','%m/%d/%Y'])::date as posting_date,
    nullif(trim(debit::varchar),'')::decimal(18,2) as debit,
    nullif(trim(credit::varchar),'')::decimal(18,2) as credit,
    _source_file, _source_row_number, _batch_id
from {{ source('raw_accounting', 'general_ledger') }}
qualify row_number() over (partition by transaction_id,property_id,account_code,posting_date,debit,credit order by _source_row_number) = 1
