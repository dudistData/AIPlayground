# Investment intelligence | Phase 1

A fictional US multifamily manager needs to explain missed budgets and identify investors exposed to affected properties. Accounting, property managers, CRM and fund administration use different identifiers. This project produces traceable answers in SQL before any AI integration.

## Run locally on Windows

Open this folder directly in VS Code. Use PowerShell from this directory throughout, including for dbt. The profile resolves the DuckDB path from the current directory. Install uv and use Python 3.11.

```powershell
uv sync --locked
uv run phase1
```

The complete command overwrites the generated exports, refreshes the local warehouse, runs dbt build and pytest, and prints up to six rows from each example. A nonzero exit indicates a failure. Close other DuckDB clients before running writers. No external services are required after installation.

To examine or edit a source file between stages, use these commands individually. Skip generation to retain manual edits.

```powershell
uv run generate-data
uv run ingest-data
uv run dbt run --project-dir dbt_project --profiles-dir dbt_project
uv run dbt test --project-dir dbt_project --profiles-dir dbt_project
uv run pytest -q
uv run ruff check src tests
uv run ruff format --check src tests
```

The generator uses Faker and a seeded random stream. Edit config/generation.yml before regenerating. Keep positive counts, stressed between zero and the property count, and use a reporting window within 2020-2099 covering at least 18 months for all capital events. The default starts in 2023. Source layout is fixed in src/investment_intelligence/manifest.txt. The single synthetic_data module keeps system exports and shared relationships together. The ingestion module only reads the exports.

In VS Code use Terminal > Run Task or Run and Debug. Select .venv/Scripts/python.exe if prompted. Use the Testing sidebar to debug pytest. If uv reports a cache permissions error, set `$env:UV_CACHE_DIR = Join-Path $PWD '.uv-cache'` in the terminal.

## Inspect the warehouse

```powershell
uv run python -c "import duckdb; db=duckdb.connect('data/warehouse/investment_intelligence.duckdb',read_only=True); print(db.execute('select * from mart.mart_portfolio_overview order by period desc limit 1').fetchall())"
uv run python -c "from investment_intelligence.pipeline import examples; examples()"
```

Open queries/ in numerical order for monthly property NOI, worst dollar variances, unit-weighted market occupancy, executed commitments, indirect investor exposure, portfolio trends and unpaid calls. Each file is independent. The exposure query returns one row per investor, fund and affected property. Do not sum commitment balances across these rows.

## Explore lineage

```powershell
uv run dbt docs generate --project-dir dbt_project --profiles-dir dbt_project
uv run dbt docs serve --project-dir dbt_project --profiles-dir dbt_project
```

Open the local address printed by dbt, select mart_property_performance and expand its lineage graph. Follow NOI through the monthly fact to accounting postings. Stop the server with Ctrl+C.

## Design notes

- [Architecture and roadmap](docs/architecture.md)
- [Dimensional model and rules](docs/data_model.md)
- [Table dictionary and direct lineage](docs/data_dictionary.md)
- [Validation results](docs/verification.md)

