"""Run from the project root. Propagate every command failure."""

import subprocess
from pathlib import Path

import duckdb

from .ingestion import DB, ingest
from .synthetic_data import generate


def examples():
    with duckdb.connect(str(DB), read_only=True) as db:
        for file in sorted(Path("queries").glob("*.sql")):
            print(file.name)
            result = db.sql(file.read_text())
            print(*result.columns)
            for row in result.fetchmany(6):
                print(*row)


def main():
    generate()
    ingest()
    subprocess.run(
        [
            "dbt",
            "build",
            "--project-dir",
            "dbt_project",
            "--profiles-dir",
            "dbt_project",
        ],
        check=True,
    )
    subprocess.run(["pytest", "-q"], check=True)
    examples()


if __name__ == "__main__":
    main()
