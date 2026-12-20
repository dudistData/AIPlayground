# Dimensional model

```mermaid
erDiagram
 DIM_MARKET ||--o{ DIM_PROPERTY : contains
 DIM_ASSET_MANAGER ||--o{ DIM_PROPERTY : manages
 DIM_FUND ||--o{ BRIDGE_FUND_PROPERTY : owns
 DIM_PROPERTY ||--o{ BRIDGE_FUND_PROPERTY : allocated
 DIM_PROPERTY ||--o{ FACT_GENERAL_LEDGER : posts
 DIM_ACCOUNT ||--o{ FACT_GENERAL_LEDGER : classifies
 DIM_DATE ||--o{ FACT_GENERAL_LEDGER : dates
 DIM_PROPERTY ||--o{ FACT_PROPERTY_MONTHLY : reports
 DIM_FUND ||--o{ FACT_PROPERTY_MONTHLY : consolidates
 DIM_DATE ||--o{ FACT_PROPERTY_MONTHLY : closes
 DIM_INVESTOR ||--o{ FACT_INVESTOR_COMMITMENT : commits
 DIM_FUND ||--o{ FACT_INVESTOR_COMMITMENT : receives
 FACT_INVESTOR_COMMITMENT ||--o{ FACT_CAPITAL_CALL : schedules
 FACT_CAPITAL_CALL ||--o{ FACT_INVESTOR_CONTRIBUTION : settles
 FACT_INVESTOR_COMMITMENT ||--o{ FACT_INVESTOR_DISTRIBUTION : pays
 DIM_INVESTOR ||--o{ FACT_FUNDRAISING_OPPORTUNITY : considers
 DIM_FUND ||--o{ FACT_FUNDRAISING_OPPORTUNITY : targets
```

See the [dictionary](data_dictionary.md) for all date roles and keys. Type 1 descriptive attributes reflect the current master. Canonical IDs come from the operational crosswalk. Deterministic MD5 strings identify entities or events within each table. Calendar keys use YYYYMMDD. Each property has one 100% owner at month end, with inclusive start and end dates. Property attributes come from operations, legal investor names from administration and investor classifications from CRM.

## Accounting policy

USD amounts use fixed precision. Generated amounts happen to be whole dollars. The ledger is a property posting extract, without balancing accounts. Monthly accrual revenue is credits less debits, including negative concessions. Costs are debits less credits. NOI equals operating revenue less operating expenses. Exclude improvements, financing and depreciation. Apply the same categories to the monthly budget. Positive actual NOI minus budgeted NOI is favorable. For example, 110,000 revenue and 40,000 costs produce 70,000 NOI, or 5,000 below a 75,000 budget, even with 25,000 improvements.

Revenue and expense exports are source controls. Never add them to ledger activity. Aggregate postings and budgets separately before joining occupancy. Portfolio occupancy at a date divides occupied units by rentable units, returning null for zero capacity. 90/100 and 400/500 combine to 490/600 or 81.67%. Do not sum snapshots through time or average property percentages.

Administration supplies executed commitments. CRM copies are reconciliation controls. Calls request money, payments settle calls and distributions return money independently. The investor mart aggregates event streams separately through union all. Uncalled equals committed less called. Outstanding equals called less contributed. No recycling, waterfalls, investor-specific property allocations, NAV or IRR. Opportunities reflect current stage only.

