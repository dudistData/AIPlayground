import uuid
from pathlib import Path

import duckdb

DB = Path("data/warehouse/investment_intelligence.duckdb")


def ingest(root=Path(".")):
    db = root / DB
    db.parent.mkdir(parents=True, exist_ok=True)
    batch = str(uuid.uuid4())
    with duckdb.connect(str(db)) as con:
        con.begin()
        for schema in ("audit", "core", "staging", "intermediate", "mart"):
            con.execute(f"create schema if not exists {schema}")
        con.execute(
            "create table if not exists audit.ingestion_batches(batch_id varchar, loaded_at timestamp, source_file varchar, records bigint)"
        )
        for relative in (
            (Path(__file__).parent / "manifest.txt").read_text().splitlines()
        ):
            path = root / "data/raw" / relative
            system = path.parent.name
            table = f"raw_{system}.{path.stem}"
            con.execute(f"create schema if not exists raw_{system}")
            reader = (
                "read_csv(?,header=true,all_varchar=true)"
                if path.suffix == ".csv"
                else "read_json_auto(?,format='array',sample_size=-1)"
            )
            con.execute(
                f"""create or replace table {table} as select *, row_number() over() as _source_row_number,
   ? as _source_system, ? as _source_file, now() as _ingested_at, ? as _batch_id from {reader}""",
                [system, relative, batch, str(path)],
            )
            con.execute(
                f"insert into audit.ingestion_batches select ?,now(),?,count(*) from {table}",
                [batch, relative],
            )
        con.commit()


if __name__ == "__main__":
    ingest()
