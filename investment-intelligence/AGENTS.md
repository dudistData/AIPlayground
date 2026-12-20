# Development agreement

Work from investment-intelligence on Python 3.11 with uv. Keep uv.lock current. Never commit generated data, virtual environments or dbt artifacts. No pushes without permission.

Keep generation, transactional ingestion and dbt separate. Preserve raw IDs and metadata. Use the manifest for exports and dbt source/ref for dependencies. Ground truth is test-only. Explain all rejections. Preserve stable canonical identifiers and test every changed grain. Aggregate independent event streams before joining. Preserve additive components and month-end snapshots. Review docs/data_model.md before editing financial logic.

Run uv run phase1 twice after model changes. Also run uv run ruff check src tests and uv run ruff format --check src tests. Update dictionary, tests and verification evidence with schema changes. Keep later phases out of scope until requested.

