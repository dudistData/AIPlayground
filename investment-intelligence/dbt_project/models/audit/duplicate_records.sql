select _source_file, _source_row_number, _batch_id from {{ source('raw_accounting', 'accounts') }}
anti join {{ ref('stg_accounting__accounts') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_accounting', 'general_ledger') }}
anti join {{ ref('stg_accounting__general_ledger') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_accounting', 'monthly_budgets') }}
anti join {{ ref('stg_accounting__monthly_budgets') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_accounting', 'operating_expenses') }}
anti join {{ ref('stg_accounting__operating_expenses') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_accounting', 'properties') }}
anti join {{ ref('stg_accounting__properties') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_accounting', 'property_revenue') }}
anti join {{ ref('stg_accounting__property_revenue') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_crm', 'classifications') }}
anti join {{ ref('stg_crm__classifications') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_crm', 'commitments') }}
anti join {{ ref('stg_crm__commitments') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_crm', 'contacts') }}
anti join {{ ref('stg_crm__contacts') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_crm', 'investors') }}
anti join {{ ref('stg_crm__investors') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_crm', 'opportunities') }}
anti join {{ ref('stg_crm__opportunities') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_fund_administration', 'capital_calls') }}
anti join {{ ref('stg_fund__capital_calls') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_fund_administration', 'commitments') }}
anti join {{ ref('stg_fund__commitments') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_fund_administration', 'contributions') }}
anti join {{ ref('stg_fund__contributions') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_fund_administration', 'distributions') }}
anti join {{ ref('stg_fund__distributions') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_fund_administration', 'funds') }}
anti join {{ ref('stg_fund__funds') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_fund_administration', 'investors') }}
anti join {{ ref('stg_fund__investors') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_fund_administration', 'ownership') }}
anti join {{ ref('stg_fund__ownership') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_fund_administration', 'properties') }}
anti join {{ ref('stg_fund__properties') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_property_management', 'addresses') }}
anti join {{ ref('stg_property__addresses') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_property_management', 'asset_managers') }}
anti join {{ ref('stg_property__asset_managers') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_property_management', 'markets') }}
anti join {{ ref('stg_property__markets') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_property_management', 'occupancy') }}
anti join {{ ref('stg_property__occupancy') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_property_management', 'properties') }}
anti join {{ ref('stg_property__properties') }} using (_source_row_number)
union all
select _source_file, _source_row_number, _batch_id from {{ source('raw_reference', 'crosswalk') }}
anti join {{ ref('stg_reference__crosswalk') }} using (_source_row_number)
