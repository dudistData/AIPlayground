import shutil
from pathlib import Path

import duckdb
import pytest

from investment_intelligence.ingestion import DB, ingest
from investment_intelligence.synthetic_data import generate, identifier


def test_identifier():
    assert identifier("property", 42) == "property-00042"


def test_repeat_and_rollback(tmp_path):
    shutil.copytree("config", tmp_path / "config")
    generate(tmp_path)

    def files():
        return {p: p.read_bytes() for p in (tmp_path / "data/raw").glob("*/*")}

    first = files()
    generate(tmp_path)
    assert files() == first

    def totals():
        with duckdb.connect(str(tmp_path / DB)) as db:
            return db.execute(
                "select count(*),sum(credit::decimal(18,2)) from raw_accounting.general_ledger"
            ).fetchone()

    ingest(tmp_path)
    before = totals()
    ingest(tmp_path)
    assert before == totals()
    (tmp_path / "data/raw/reference/crosswalk.csv").unlink()
    with pytest.raises(duckdb.IOException):
        ingest(tmp_path)
    assert before == totals()


def model(path, **refs):
    sql = Path("dbt_project/models", path + ".sql").read_text()
    for name, value in refs.items():
        sql = sql.replace("{{ ref('" + name + "') }}", value)
    return sql


def test_known_noi():
    with duckdb.connect() as db:
        actual = model(
            "intermediate/int_actuals",
            int_gl_classified="""(values
  ('p',date '2025-01-31','revenue',110000,null),
  ('p',date '2025-01-31','opex',40000,null),
  ('p',date '2025-01-31','capex',25000,null),
  ('p',date '2025-01-31','financing',8000,null),
  ('p',date '2025-01-31','other',5000,null)) g(property_key,period,category,amount,reason)""",
        )
        sql = model(
            "core/fact_property_monthly",
            int_actuals=f"({actual})",
            int_budget="(select 'p' property_key,date '2025-01-31' as period,115000 budgeted_revenue,40000 budgeted_operating_expenses)",
            int_keys="(select 'p' entity_key,'pm' system_name,'P1' source_id)",
            stg_property__occupancy="(select 'P1' property_id,date '2025-01-31' snapshot_date,90 occupied_units,100 rentable_units)",
            bridge_fund_property="(select 'p' property_key,'f' fund_key,date '2020-01-01' start_date,date '2099-12-31' end_date)",
        )
        assert db.execute(f"select noi,noi_variance from ({sql})").fetchone() == (
            70000,
            -5000,
        )


def test_weighted():
    with duckdb.connect() as db:
        cols = [
            "operating_revenue",
            "operating_expenses",
            "noi",
            "budgeted_revenue",
            "budgeted_operating_expenses",
            "budgeted_noi",
            "noi_variance",
            "capital_expenditures",
            "financing_expenses",
            "other_expenses",
        ]
        fixture = (
            "(select 1 as period,"
            + ",".join("0 as " + c for c in cols)
            + ",* from (values (90,100),(400,500)) t(occupied_units,rentable_units))"
        )
        sql = model("marts/mart_portfolio_overview", mart_fund_performance=fixture)
        assert db.execute(f"select occupancy from ({sql})").fetchone()[
            0
        ] == pytest.approx(490 / 600)


@pytest.mark.skipif(not DB.exists(), reason="requires dbt build")
def test_scenarios():
    import yaml

    c = yaml.safe_load(Path("config/generation.yml").read_text())
    with duckdb.connect(str(DB), read_only=True) as db:
        if not db.execute(
            "select count(*) from information_schema.tables where table_name='mart_property_performance'"
        ).fetchone()[0]:
            pytest.skip("build marts first")
        assert (
            db.execute(
                "select count(*) from mart.mart_property_performance"
            ).fetchone()[0]
            == c["properties"] * c["months"]
        )
        for i in range(c["stressed"]):
            assert (
                db.execute(
                    "select sum(noi_variance) from mart.mart_property_performance where property_id=?",
                    [identifier("property", i)],
                ).fetchone()[0]
                < 0
            )
