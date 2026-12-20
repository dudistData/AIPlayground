# Warehouse dictionary

Keys below are logical. Raw grain is a physical export row and staging grain is a distinct source tuple. Business references for both follow source IDs in the same system. Amount means USD for the named event or monthly account. Percent ownership uses 0 to 100 and occupancy uses 0 to 1. Period means month end. Source ordinals are one-based. See data_model.md for calculations.

## audit.duplicate_records

One excluded copy. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_fund_administration.capital_calls, raw_property_management.properties, raw_accounting.accounts, raw_accounting.operating_expenses, raw_fund_administration.properties, raw_accounting.property_revenue, raw_crm.classifications, raw_accounting.general_ledger, raw_property_management.asset_managers, raw_accounting.monthly_budgets, raw_fund_administration.contributions, raw_fund_administration.ownership, raw_crm.opportunities, raw_property_management.addresses, raw_fund_administration.distributions, raw_property_management.markets, raw_reference.crosswalk, raw_crm.investors, raw_fund_administration.investors, raw_crm.commitments, raw_property_management.occupancy, raw_fund_administration.commitments, raw_accounting.properties, raw_fund_administration.funds, raw_crm.contacts, stg_accounting__accounts, stg_accounting__general_ledger, stg_accounting__monthly_budgets, stg_accounting__operating_expenses, stg_accounting__properties, stg_accounting__property_revenue, stg_crm__classifications, stg_crm__commitments, stg_crm__contacts, stg_crm__investors, stg_crm__opportunities, stg_fund__capital_calls, stg_fund__commitments, stg_fund__contributions, stg_fund__distributions, stg_fund__funds, stg_fund__investors, stg_fund__ownership, stg_fund__properties, stg_property__addresses, stg_property__asset_managers, stg_property__markets, stg_property__occupancy, stg_property__properties, stg_reference__crosswalk.

No additional enforced foreign keys.

`_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## audit.ingestion_batches

One file within a load. Logical key is `batch_id source_file`.

Inputs include Python ingestion.

No additional enforced foreign keys.

`batch_id VARCHAR`, `loaded_at TIMESTAMP`, `source_file VARCHAR`, `records BIGINT`

## audit.rejected_records

One invalid ledger posting. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include int_gl_classified.

References include property_key -> dim_property, account_key -> dim_account.

`transaction_id VARCHAR`, `property_id VARCHAR`, `account_code VARCHAR`, `posting_date DATE`, `debit DECIMAL(18,2)`, `credit DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`, `property_key VARCHAR`, `account_key VARCHAR`, `category VARCHAR`, `period DATE`, `amount DECIMAL(18,2)`, `reason VARCHAR`

## core.bridge_fund_property

One ownership interval. Logical key is `fund_property_key`.

Inputs include stg_fund__ownership, int_keys.

References include property_key -> dim_property, fund_key -> dim_fund.

`fund_property_key VARCHAR`, `property_key VARCHAR`, `fund_key VARCHAR`, `start_date DATE`, `end_date DATE`, `ownership_pct DECIMAL(18,2)`

## core.dim_account

One account. Logical key is `account_key`.

Inputs include stg_accounting__accounts.

No additional enforced foreign keys.

`account_key VARCHAR`, `account_code VARCHAR`, `account_name VARCHAR`, `category VARCHAR`

## core.dim_asset_manager

One asset manager. Logical key is `asset_manager_key`.

Inputs include stg_property__asset_managers.

No additional enforced foreign keys.

`asset_manager_key VARCHAR`, `manager_id VARCHAR`, `manager_name VARCHAR`

## core.dim_date

One date. Logical key is `date_key`.

Inputs include .

No additional enforced foreign keys.

`date_key INTEGER`, `calendar_date DATE`, `calendar_year BIGINT`, `calendar_month BIGINT`, `month_end DATE`

## core.dim_fund

One fund. Logical key is `fund_key`.

Inputs include stg_fund__funds, int_keys.

No additional enforced foreign keys.

`fund_key VARCHAR`, `fund_id VARCHAR`, `fund_name VARCHAR`, `strategy VARCHAR`, `vintage INTEGER`

## core.dim_investor

One investor. Logical key is `investor_key`.

Inputs include stg_fund__investors, int_keys, stg_crm__investors, stg_crm__classifications.

No additional enforced foreign keys.

`investor_key VARCHAR`, `investor_id VARCHAR`, `legal_name VARCHAR`, `investor_name VARCHAR`, `classification VARCHAR`

## core.dim_market

One market. Logical key is `market_key`.

Inputs include stg_property__markets.

No additional enforced foreign keys.

`market_key VARCHAR`, `market_id VARCHAR`, `market_name VARCHAR`, `state_code VARCHAR`

## core.dim_property

One property. Logical key is `property_key`.

Inputs include stg_property__properties, stg_property__addresses, int_keys.

References include market_key -> dim_market, asset_manager_key -> dim_asset_manager.

`property_key VARCHAR`, `property_id VARCHAR`, `property_name VARCHAR`, `street VARCHAR`, `market_key VARCHAR`, `asset_manager_key VARCHAR`, `units INTEGER`

## core.fact_capital_call

One capital call. Logical key is `call_line_key`.

Inputs include stg_fund__capital_calls, int_commitments.

References include commitment_key -> fact_investor_commitment, investor_key -> dim_investor, fund_key -> dim_fund, call_date_key -> dim_date, due_date_key -> dim_date.

`call_line_key VARCHAR`, `line_id VARCHAR`, `commitment_key VARCHAR`, `investor_key VARCHAR`, `fund_key VARCHAR`, `call_date_key INTEGER`, `due_date_key INTEGER`, `amount DECIMAL(18,2)`

## core.fact_fundraising_opportunity

One fundraising opportunity. Logical key is `opportunity_key`.

Inputs include stg_crm__opportunities, int_keys.

References include investor_key -> dim_investor, fund_key -> dim_fund, close_date_key -> dim_date.

`opportunity_key VARCHAR`, `opportunity_id VARCHAR`, `investor_key VARCHAR`, `fund_key VARCHAR`, `close_date_key INTEGER`, `stage VARCHAR`, `amount DECIMAL(18,2)`

## core.fact_general_ledger

One general ledger. Logical key is `transaction_key`.

Inputs include int_gl_classified.

References include property_key -> dim_property, account_key -> dim_account, posting_date_key -> dim_date.

`transaction_key VARCHAR`, `transaction_id VARCHAR`, `property_key VARCHAR`, `account_key VARCHAR`, `posting_date_key INTEGER`, `debit DECIMAL(18,2)`, `credit DECIMAL(18,2)`, `amount DECIMAL(18,2)`

## core.fact_investor_commitment

One investor commitment. Logical key is `commitment_key`.

Inputs include int_commitments.

References include investor_key -> dim_investor, fund_key -> dim_fund, commitment_date_key -> dim_date.

`commitment_key VARCHAR`, `commitment_id VARCHAR`, `investor_key VARCHAR`, `fund_key VARCHAR`, `commitment_date_key INTEGER`, `amount DECIMAL(18,2)`

## core.fact_investor_contribution

One investor contribution. Logical key is `contribution_key`.

Inputs include stg_fund__contributions, fact_capital_call.

References include call_line_key -> fact_capital_call, commitment_key -> fact_investor_commitment, investor_key -> dim_investor, fund_key -> dim_fund, payment_date_key -> dim_date.

`contribution_key VARCHAR`, `payment_id VARCHAR`, `call_line_key VARCHAR`, `commitment_key VARCHAR`, `investor_key VARCHAR`, `fund_key VARCHAR`, `payment_date_key INTEGER`, `amount DECIMAL(18,2)`

## core.fact_investor_distribution

One investor distribution. Logical key is `distribution_key`.

Inputs include stg_fund__distributions, int_commitments.

References include commitment_key -> fact_investor_commitment, investor_key -> dim_investor, fund_key -> dim_fund, distribution_date_key -> dim_date.

`distribution_key VARCHAR`, `distribution_id VARCHAR`, `commitment_key VARCHAR`, `investor_key VARCHAR`, `fund_key VARCHAR`, `distribution_date_key INTEGER`, `amount DECIMAL(18,2)`

## core.fact_property_monthly

One property and month. Logical key is `property_month_key`.

Inputs include int_actuals, int_budget, int_keys, stg_property__occupancy, bridge_fund_property.

References include property_key -> dim_property, fund_key -> dim_fund, reporting_date_key -> dim_date.

`property_month_key VARCHAR`, `property_key VARCHAR`, `fund_key VARCHAR`, `reporting_date_key INTEGER`, `period DATE`, `operating_revenue DECIMAL(38,2)`, `operating_expenses DECIMAL(38,2)`, `noi DECIMAL(38,2)`, `budgeted_revenue DECIMAL(38,2)`, `budgeted_operating_expenses DECIMAL(38,2)`, `budgeted_noi DECIMAL(38,2)`, `noi_variance DECIMAL(38,2)`, `capital_expenditures DECIMAL(38,2)`, `financing_expenses DECIMAL(38,2)`, `other_expenses DECIMAL(38,2)`, `occupied_units INTEGER`, `rentable_units INTEGER`

## intermediate.int_actuals

One property and month. Logical key is `property_key period`.

Inputs include int_gl_classified.

References include property_key -> dim_property.

`property_key VARCHAR`, `period DATE`, `operating_revenue DECIMAL(38,2)`, `operating_expenses DECIMAL(38,2)`, `capital_expenditures DECIMAL(38,2)`, `financing_expenses DECIMAL(38,2)`, `other_expenses DECIMAL(38,2)`

## intermediate.int_budget

One property and month. Logical key is `property_key period`.

Inputs include stg_accounting__monthly_budgets, stg_accounting__accounts, int_keys.

References include property_key -> dim_property.

`property_key VARCHAR`, `period DATE`, `budgeted_revenue DECIMAL(38,2)`, `budgeted_operating_expenses DECIMAL(38,2)`

## intermediate.int_commitments

One commitments. Logical key is `commitment_id`.

Inputs include stg_fund__commitments, int_keys, stg_crm__commitments.

References include commitment_key -> fact_investor_commitment, investor_key -> dim_investor, fund_key -> dim_fund.

`commitment_id VARCHAR`, `investor_id VARCHAR`, `fund_id VARCHAR`, `commitment_date DATE`, `amount DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`, `commitment_key VARCHAR`, `investor_key VARCHAR`, `fund_key VARCHAR`, `crm_amount DECIMAL(18,2)`, `crm_date DATE`, `crm_investor_key VARCHAR`, `crm_fund_key VARCHAR`

## intermediate.int_gl_classified

One gl classified. Logical key is `transaction_id`.

Inputs include stg_accounting__general_ledger, int_keys, stg_accounting__accounts.

References include property_key -> dim_property, account_key -> dim_account.

`transaction_id VARCHAR`, `property_id VARCHAR`, `account_code VARCHAR`, `posting_date DATE`, `debit DECIMAL(18,2)`, `credit DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`, `property_key VARCHAR`, `account_key VARCHAR`, `category VARCHAR`, `period DATE`, `amount DECIMAL(18,2)`, `reason VARCHAR`

## intermediate.int_keys

One system and source identifier. Logical key is `system_name source_id`.

Inputs include stg_reference__crosswalk.

No additional enforced foreign keys.

`entity VARCHAR`, `system_name VARCHAR`, `source_id VARCHAR`, `canonical_id VARCHAR`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`, `entity_key VARCHAR`

## mart.mart_fund_performance

One fund and month. Logical key is `fund_key period`.

Inputs include mart_property_performance.

References include fund_key -> dim_fund.

`fund_key VARCHAR`, `fund_name VARCHAR`, `period DATE`, `operating_revenue DECIMAL(38,2)`, `operating_expenses DECIMAL(38,2)`, `noi DECIMAL(38,2)`, `budgeted_revenue DECIMAL(38,2)`, `budgeted_operating_expenses DECIMAL(38,2)`, `budgeted_noi DECIMAL(38,2)`, `noi_variance DECIMAL(38,2)`, `capital_expenditures DECIMAL(38,2)`, `financing_expenses DECIMAL(38,2)`, `other_expenses DECIMAL(38,2)`, `occupied_units HUGEINT`, `rentable_units HUGEINT`

## mart.mart_fundraising_pipeline

One mart fundraising pipeline. Logical key is `opportunity_key`.

Inputs include fact_fundraising_opportunity, dim_investor, dim_fund.

References include investor_key -> dim_investor, fund_key -> dim_fund, close_date_key -> dim_date.

`opportunity_key VARCHAR`, `opportunity_id VARCHAR`, `investor_key VARCHAR`, `fund_key VARCHAR`, `close_date_key INTEGER`, `stage VARCHAR`, `amount DECIMAL(18,2)`, `legal_name VARCHAR`, `fund_name VARCHAR`

## mart.mart_investor_commitments

One investor and fund. Logical key is `investor_key fund_key`.

Inputs include fact_investor_commitment, fact_capital_call, fact_investor_contribution, fact_investor_distribution, dim_investor, dim_fund.

References include investor_key -> dim_investor, fund_key -> dim_fund.

`investor_key VARCHAR`, `fund_key VARCHAR`, `legal_name VARCHAR`, `fund_name VARCHAR`, `committed DECIMAL(38,2)`, `called DECIMAL(38,2)`, `contributed DECIMAL(38,2)`, `distributed DECIMAL(38,2)`

## mart.mart_portfolio_overview

One portfolio month. Logical key is `period`.

Inputs include mart_fund_performance.

No additional enforced foreign keys.

`period DATE`, `operating_revenue DECIMAL(38,2)`, `operating_expenses DECIMAL(38,2)`, `noi DECIMAL(38,2)`, `budgeted_revenue DECIMAL(38,2)`, `budgeted_operating_expenses DECIMAL(38,2)`, `budgeted_noi DECIMAL(38,2)`, `noi_variance DECIMAL(38,2)`, `capital_expenditures DECIMAL(38,2)`, `financing_expenses DECIMAL(38,2)`, `other_expenses DECIMAL(38,2)`, `occupied_units HUGEINT`, `rentable_units HUGEINT`, `occupancy DOUBLE`

## mart.mart_property_performance

One property and month. Logical key is `property_month_key`.

Inputs include fact_property_monthly, dim_property, dim_market, dim_asset_manager, dim_fund.

References include property_key -> dim_property, fund_key -> dim_fund, reporting_date_key -> dim_date.

`property_month_key VARCHAR`, `property_key VARCHAR`, `fund_key VARCHAR`, `reporting_date_key INTEGER`, `period DATE`, `operating_revenue DECIMAL(38,2)`, `operating_expenses DECIMAL(38,2)`, `noi DECIMAL(38,2)`, `budgeted_revenue DECIMAL(38,2)`, `budgeted_operating_expenses DECIMAL(38,2)`, `budgeted_noi DECIMAL(38,2)`, `noi_variance DECIMAL(38,2)`, `capital_expenditures DECIMAL(38,2)`, `financing_expenses DECIMAL(38,2)`, `other_expenses DECIMAL(38,2)`, `occupied_units INTEGER`, `rentable_units INTEGER`, `property_id VARCHAR`, `property_name VARCHAR`, `market_name VARCHAR`, `manager_name VARCHAR`, `fund_name VARCHAR`

## raw_accounting.accounts

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include accounting/accounts.

No additional enforced foreign keys.

`account_code VARCHAR`, `account_name VARCHAR`, `category VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_accounting.general_ledger

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include accounting/general_ledger.

References include property_id -> properties, account_code -> accounts.

`transaction_id VARCHAR`, `property_id VARCHAR`, `account_code VARCHAR`, `posting_date VARCHAR`, `debit VARCHAR`, `credit VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_accounting.monthly_budgets

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include accounting/monthly_budgets.

References include account_code -> accounts.

`property_id VARCHAR`, `account_code VARCHAR`, `period VARCHAR`, `amount VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_accounting.operating_expenses

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include accounting/operating_expenses.

References include account_code -> accounts.

`property_id VARCHAR`, `account_code VARCHAR`, `period VARCHAR`, `amount VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_accounting.properties

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include accounting/properties.

No additional enforced foreign keys.

`property_id VARCHAR`, `property_name VARCHAR`, `street VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_accounting.property_revenue

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include accounting/property_revenue.

References include account_code -> accounts.

`property_id VARCHAR`, `account_code VARCHAR`, `period VARCHAR`, `amount VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_crm.classifications

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include crm/classifications.

No additional enforced foreign keys.

`class_id BIGINT`, `classification VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_crm.commitments

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include crm/commitments.

References include investor_id -> investors, fund_id -> funds or crosswalk.

`commitment_id VARCHAR`, `investor_id VARCHAR`, `fund_id VARCHAR`, `commitment_date DATE`, `amount BIGINT`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_crm.contacts

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include crm/contacts.

References include investor_id -> investors.

`contact_id BIGINT`, `investor_id VARCHAR`, `contact_name VARCHAR`, `email VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_crm.investors

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include crm/investors.

References include class_id -> classifications.

`investor_id VARCHAR`, `investor_name VARCHAR`, `class_id BIGINT`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_crm.opportunities

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include crm/opportunities.

References include investor_id -> investors, fund_id -> funds or crosswalk.

`opportunity_id BIGINT`, `investor_id VARCHAR`, `fund_id VARCHAR`, `stage VARCHAR`, `amount BIGINT`, `close_date DATE`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_fund_administration.capital_calls

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include fund_administration/capital_calls.

References include commitment_id -> commitments.

`line_id VARCHAR`, `commitment_id VARCHAR`, `call_date VARCHAR`, `due_date VARCHAR`, `amount VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_fund_administration.commitments

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include fund_administration/commitments.

References include investor_id -> investors, fund_id -> funds or crosswalk.

`commitment_id VARCHAR`, `investor_id VARCHAR`, `fund_id VARCHAR`, `commitment_date VARCHAR`, `amount VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_fund_administration.contributions

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include fund_administration/contributions.

References include line_id -> capital_calls.

`payment_id VARCHAR`, `line_id VARCHAR`, `payment_date VARCHAR`, `amount VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_fund_administration.distributions

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include fund_administration/distributions.

References include commitment_id -> commitments.

`distribution_id VARCHAR`, `commitment_id VARCHAR`, `distribution_date VARCHAR`, `amount VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_fund_administration.funds

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include fund_administration/funds.

No additional enforced foreign keys.

`fund_id VARCHAR`, `fund_name VARCHAR`, `strategy VARCHAR`, `vintage BIGINT`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_fund_administration.investors

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include fund_administration/investors.

No additional enforced foreign keys.

`investor_id VARCHAR`, `legal_name VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_fund_administration.ownership

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include fund_administration/ownership.

References include fund_id -> funds or crosswalk.

`property_id VARCHAR`, `fund_id VARCHAR`, `start_date VARCHAR`, `end_date VARCHAR`, `ownership_pct VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_fund_administration.properties

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include fund_administration/properties.

No additional enforced foreign keys.

`property_id VARCHAR`, `legal_name VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_property_management.addresses

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include property_management/addresses.

No additional enforced foreign keys.

`property_id VARCHAR`, `street VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_property_management.asset_managers

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include property_management/asset_managers.

No additional enforced foreign keys.

`manager_id VARCHAR`, `manager_name VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_property_management.markets

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include property_management/markets.

No additional enforced foreign keys.

`market_id VARCHAR`, `market_name VARCHAR`, `state_code VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_property_management.occupancy

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include property_management/occupancy.

No additional enforced foreign keys.

`property_id VARCHAR`, `snapshot_date VARCHAR`, `occupied_units VARCHAR`, `rentable_units VARCHAR`, `monthly_rent VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_property_management.properties

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include property_management/properties.

References include market_id -> markets, manager_id -> asset_managers.

`property_id VARCHAR`, `property_name VARCHAR`, `market_id VARCHAR`, `manager_id VARCHAR`, `units VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## raw_reference.crosswalk

One export row. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include reference/crosswalk.

No additional enforced foreign keys.

`entity VARCHAR`, `system_name VARCHAR`, `source_id VARCHAR`, `canonical_id VARCHAR`, `_source_row_number BIGINT`, `_source_system VARCHAR`, `_source_file VARCHAR`, `_ingested_at TIMESTAMP WITH TIME ZONE`, `_batch_id VARCHAR`

## staging.stg_accounting__accounts

One distinct accounts tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_accounting.accounts.

No additional enforced foreign keys.

`account_code VARCHAR`, `account_name VARCHAR`, `category VARCHAR`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_accounting__general_ledger

One distinct general ledger tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_accounting.general_ledger.

References include property_id -> properties, account_code -> accounts.

`transaction_id VARCHAR`, `property_id VARCHAR`, `account_code VARCHAR`, `posting_date DATE`, `debit DECIMAL(18,2)`, `credit DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_accounting__monthly_budgets

One distinct monthly budgets tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_accounting.monthly_budgets.

References include account_code -> accounts.

`property_id VARCHAR`, `account_code VARCHAR`, `period DATE`, `amount DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_accounting__operating_expenses

One distinct operating expenses tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_accounting.operating_expenses.

References include account_code -> accounts.

`property_id VARCHAR`, `account_code VARCHAR`, `period DATE`, `amount DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_accounting__properties

One distinct properties tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_accounting.properties.

No additional enforced foreign keys.

`property_id VARCHAR`, `property_name VARCHAR`, `street VARCHAR`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_accounting__property_revenue

One distinct property revenue tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_accounting.property_revenue.

References include account_code -> accounts.

`property_id VARCHAR`, `account_code VARCHAR`, `period DATE`, `amount DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_crm__classifications

One distinct classifications tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_crm.classifications.

No additional enforced foreign keys.

`class_id VARCHAR`, `classification VARCHAR`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_crm__commitments

One distinct commitments tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_crm.commitments.

References include investor_id -> investors, fund_id -> funds or crosswalk.

`commitment_id VARCHAR`, `investor_id VARCHAR`, `fund_id VARCHAR`, `commitment_date DATE`, `amount DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_crm__contacts

One distinct contacts tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_crm.contacts.

References include investor_id -> investors.

`contact_id VARCHAR`, `investor_id VARCHAR`, `contact_name VARCHAR`, `email VARCHAR`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_crm__investors

One distinct investors tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_crm.investors.

References include class_id -> classifications.

`investor_id VARCHAR`, `investor_name VARCHAR`, `class_id VARCHAR`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_crm__opportunities

One distinct opportunities tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_crm.opportunities.

References include investor_id -> investors, fund_id -> funds or crosswalk.

`opportunity_id VARCHAR`, `investor_id VARCHAR`, `fund_id VARCHAR`, `stage VARCHAR`, `amount DECIMAL(18,2)`, `close_date DATE`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_fund__capital_calls

One distinct capital calls tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_fund_administration.capital_calls.

References include commitment_id -> commitments.

`line_id VARCHAR`, `commitment_id VARCHAR`, `call_date DATE`, `due_date DATE`, `amount DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_fund__commitments

One distinct commitments tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_fund_administration.commitments.

References include investor_id -> investors, fund_id -> funds or crosswalk.

`commitment_id VARCHAR`, `investor_id VARCHAR`, `fund_id VARCHAR`, `commitment_date DATE`, `amount DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_fund__contributions

One distinct contributions tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_fund_administration.contributions.

References include line_id -> capital_calls.

`payment_id VARCHAR`, `line_id VARCHAR`, `payment_date DATE`, `amount DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_fund__distributions

One distinct distributions tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_fund_administration.distributions.

References include commitment_id -> commitments.

`distribution_id VARCHAR`, `commitment_id VARCHAR`, `distribution_date DATE`, `amount DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_fund__funds

One distinct funds tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_fund_administration.funds.

No additional enforced foreign keys.

`fund_id VARCHAR`, `fund_name VARCHAR`, `strategy VARCHAR`, `vintage INTEGER`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_fund__investors

One distinct investors tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_fund_administration.investors.

No additional enforced foreign keys.

`investor_id VARCHAR`, `legal_name VARCHAR`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_fund__ownership

One distinct ownership tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_fund_administration.ownership.

References include fund_id -> funds or crosswalk.

`property_id VARCHAR`, `fund_id VARCHAR`, `start_date DATE`, `end_date DATE`, `ownership_pct DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_fund__properties

One distinct properties tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_fund_administration.properties.

No additional enforced foreign keys.

`property_id VARCHAR`, `legal_name VARCHAR`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_property__addresses

One distinct addresses tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_property_management.addresses.

No additional enforced foreign keys.

`property_id VARCHAR`, `street VARCHAR`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_property__asset_managers

One distinct asset managers tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_property_management.asset_managers.

No additional enforced foreign keys.

`manager_id VARCHAR`, `manager_name VARCHAR`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_property__markets

One distinct markets tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_property_management.markets.

No additional enforced foreign keys.

`market_id VARCHAR`, `market_name VARCHAR`, `state_code VARCHAR`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_property__occupancy

One distinct occupancy tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_property_management.occupancy.

No additional enforced foreign keys.

`property_id VARCHAR`, `snapshot_date DATE`, `occupied_units INTEGER`, `rentable_units INTEGER`, `monthly_rent DECIMAL(18,2)`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_property__properties

One distinct properties tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_property_management.properties.

References include market_id -> markets, manager_id -> asset_managers.

`property_id VARCHAR`, `property_name VARCHAR`, `market_id VARCHAR`, `manager_id VARCHAR`, `units INTEGER`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`

## staging.stg_reference__crosswalk

One distinct crosswalk tuple. Logical key is `_batch_id _source_file _source_row_number`.

Inputs include raw_reference.crosswalk.

No additional enforced foreign keys.

`entity VARCHAR`, `system_name VARCHAR`, `source_id VARCHAR`, `canonical_id VARCHAR`, `_source_file VARCHAR`, `_source_row_number BIGINT`, `_batch_id VARCHAR`
