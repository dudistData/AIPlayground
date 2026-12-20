with counts as (
select (select count(*) from {{ source('raw_accounting','general_ledger') }}) as raw_rows,
 (select count(*) from {{ ref('fact_general_ledger') }}) as accepted,
 (select count(*) from {{ ref('duplicate_records') }} where _source_file='accounting/general_ledger.csv') as duplicates,
 count(*) as rejected, count(*) filter(reason='invalid date') as invalid_dates,
 count(*) filter(reason='unmatched property') as missing from {{ ref('rejected_records') }}
)
select * from counts where raw_rows<>accepted+duplicates+rejected or duplicates<>1 or invalid_dates<>1 or missing<>1 or rejected<>2
