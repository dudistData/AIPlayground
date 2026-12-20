with balance as (
select (select sum(credit::decimal(18,2)-debit::decimal(18,2)) from {{ source('raw_accounting','general_ledger') }}) as original,
(select sum(credit::decimal(18,2)-debit::decimal(18,2)) from {{ source('raw_accounting','general_ledger') }} join {{ ref('duplicate_records') }} using(_source_file,_source_row_number,_batch_id)) as duplicate_amount,
(select sum(credit-debit) from {{ ref('rejected_records') }}) as rejected,
(select sum(credit-debit) from {{ ref('fact_general_ledger') }}) as accepted)
select * from balance where original is distinct from accepted+rejected+duplicate_amount
