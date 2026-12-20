# Default build evidence

Seed 42, January 2023 through December 2025. Two full runs succeeded. Counts and DuckDB bit_xor(hash(row)) matched across all 20 core and mart tables. This is a repeatability check, not a proof of equality. 52 dbt models, 243 dbt tests, five pytest cases and Ruff passed. dbt generated its catalog. VS Code commands were exercised from PowerShell. The interactive debugger was not tested.

|Table|Rows|
|---|---:|
|bridge_fund_property|50|
|dim_account|12|
|dim_asset_manager|15|
|dim_date|73049|
|dim_fund|5|
|dim_investor|500|
|dim_market|10|
|dim_property|50|
|fact_capital_call|3000|
|fact_fundraising_opportunity|1700|
|fact_general_ledger|50400|
|fact_investor_commitment|1500|
|fact_investor_contribution|3000|
|fact_investor_distribution|1500|
|fact_property_monthly|1800|
|mart_fund_performance|180|
|mart_fundraising_pipeline|1700|
|mart_investor_commitments|1500|
|mart_portfolio_overview|36|
|mart_property_performance|1800|

## Sample answers from queries 01 through 07

1. Macias Gardens earned $150,982 NOI in January 2023.
2. Larsen Gardens had the largest December 2025 shortfall at $365,252.
3. Atlanta had 91.44% occupancy at December 2025 month end.
4. Meridian Residential 1 secured $1,644,600,000 in commitments.
5. Morrow, Richardson and Carson participates in Meridian Residential 5, which holds Larsen Gardens.
6. Portfolio NOI was $13,632,555 in January 2023 and $14,472,151 in December 2025.
7. Meridian Residential 1 called $986,760,000 and received $958,920,000, leaving $27,840,000 outstanding.

