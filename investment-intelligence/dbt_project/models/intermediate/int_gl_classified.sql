select g.*, k.entity_key as property_key, md5(g.account_code) as account_key,
    a.category, last_day(posting_date) as period,
    case when category='revenue' then credit-debit else debit-credit end as amount,
    case when posting_date is null then 'invalid date'
         when k.entity_key is null then 'unmatched property'
         when category is null then 'unknown account'
         when debit is null or credit is null then 'missing amount' end as reason
from {{ ref('stg_accounting__general_ledger') }} g
left join {{ ref('int_keys') }} k on system_name='accounting' and g.property_id=k.source_id
left join {{ ref('stg_accounting__accounts') }} a using(account_code)
