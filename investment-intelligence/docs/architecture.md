# Data flow

```mermaid
flowchart LR
  G[Seeded Python and Faker] --> C[CRM JSON]
  G --> A[Accounting CSV]
  G --> P[Property management CSV and JSON]
  G --> F[Administration CSV and JSON]
  G --> X[Reference CSV]
  G --> T[Validation truth]
  C & A & P & F & X --> I[Python loader]
  I --> R[DuckDB raw schemas]
  R --> S[dbt staging views]
  S --> J[Intermediate tables]
  J --> D[Conformed core]
  D --> M[Analytical marts]
  R & J --> Q[Audit]
  T -.-> V[Independent validation]
```

DuckDB keeps joins and decimal aggregation local. dbt owns business logic and documents dependencies. uv locks the Windows environment. The Python package provides entry points and testable functions without an orchestration server.

## Refresh and exceptions

One DuckDB transaction replaces the 25 manifest tables and appends batch/file counts. An unreadable file rolls back that ingestion. dbt builds downstream tables individually, so inspect failures before consuming a refreshed warehouse. Raw data is current-state only. Archive inputs separately for historical replay.

Each raw row retains system, relative file, ordinal, timestamp and batch. Staging trims values, normalizes blank strings and dates, and keeps the first exact source tuple. audit.duplicate_records points to excluded raw copies by batch, file and ordinal. Conflicting keys fail downstream constraints where covered. Numeric cast failures stop the build. Optional contact email may be null.

The ledger injects a duplicate, an impossible date and an alternate accounting identifier withheld from reference.crosswalk. audit.rejected_records preserves invalid and unmatched postings with reasons. Trace back to the original date by joining the raw ledger on metadata. The complete validation map is in data/ground_truth/mapping.json. Only approved crosswalk rows enter dbt. Audit exception tables refresh per build. Reconciliation failures are recorded in dbt run_results.json and console output. The controls target the supplied defects and do not provide universal quarantine for arbitrary new inputs.

## Future work only

2. Compare deterministic and advanced entity resolution against truth. Govern grain, dimensions and metric formulas with YAML and Pydantic.
3. Use canonical IDs for NetworkX investor, fund and asset relationships.
4. Link documents to those IDs and retrieve using ChromaDB and Sentence Transformers.
5. Route requests with LangGraph and Ollama.
6. Score numerical answers against SQL fixtures and assess retrieval relevance.
7. Demonstrate results and provenance in Streamlit.

