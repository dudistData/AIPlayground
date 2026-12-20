select md5(account_code) as account_key,account_code, account_name, category from {{ ref('stg_accounting__accounts') }}
