with reports as (
select * from {{ ref('stg_accounting__property_revenue') }}
union all select * from {{ ref('stg_accounting__operating_expenses') }}
), ledger as (
select property_id,account_code,period,sum(amount) actual from {{ ref('int_gl_classified') }}
where reason is null and category in ('revenue','opex') group by all
)
select * from reports full join ledger using(property_id,account_code,period)
where amount is distinct from actual
