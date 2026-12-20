"""Build a common population, then export independent system views."""

import calendar
import csv
import json
import random
from collections import defaultdict
from datetime import date, timedelta
from pathlib import Path

import yaml
from faker import Faker


def identifier(prefix, n):
    return f"{prefix}-{n:05}"


def generate(root=Path(".")):
    c = yaml.safe_load((root / "config/generation.yml").read_text())
    rng = random.Random(c["seed"])
    fake = Faker("en_US")
    fake.seed_instance(c["seed"])
    tables = defaultdict(list)

    def add(table, fields, *values):
        tables[table].append(dict(zip(fields.split(), values, strict=True)))

    def link(kind, n, **sources):
        for system, value in sources.items():
            add(
                "reference.crosswalk",
                "entity system_name source_id canonical_id",
                kind,
                system,
                value,
                identifier(kind, n),
            )

    def month(m):
        y = c["year"] + m // 12
        k = m % 12 + 1
        return date(y, k, calendar.monthrange(y, k)[1])

    pm = "property_management."
    fa = "fund_administration."
    for i, city in enumerate(
        [
            "Atlanta",
            "Austin",
            "Charlotte",
            "Dallas",
            "Denver",
            "Nashville",
            "Orlando",
            "Phoenix",
            "Raleigh",
            "Tampa",
        ]
    ):
        add(
            pm + "markets",
            "market_id market_name state_code",
            i,
            city,
            ["GA", "TX", "NC", "TX", "CO", "TN", "FL", "AZ", "NC", "FL"][i],
        )
    for i in range(15):
        add(pm + "asset_managers", "manager_id manager_name", i, fake.name())
    for i in range(c["funds"]):
        link("fund", i, crm=f"CF{i}", admin=f"F{i}")
        add(
            fa + "funds",
            "fund_id fund_name strategy vintage",
            f"F{i}",
            f"Meridian Residential {i + 1}",
            ["Core", "Core Plus", "Value Add", "Value Add", "Opportunistic"][i % 5],
            2018 + i % 5,
        )
    for i, label in enumerate(
        [
            "Pension",
            "Endowment",
            "Foundation",
            "Family office",
            "Insurance",
            "Individual",
        ]
    ):
        add("crm.classifications", "class_id classification", i, label)
    for i in range(c["investors"]):
        name = fake.company() if i % 6 != 5 else fake.name()
        link("investor", i, crm=f"C{i}", admin=f"I{i}")
        add("crm.investors", "investor_id investor_name class_id", f"C{i}", name, i % 6)
        add(
            "crm.contacts",
            "contact_id investor_id contact_name email",
            i,
            f"C{i}",
            fake.name(),
            None if i % 17 == 0 else f"contact{i}@example.org",
        )
        add(fa + "investors", "investor_id legal_name", f"I{i}", name.upper())
    for j in range(c["commitments"] + 200):
        i = j % c["investors"]
        f = (i + j // c["investors"]) % c["funds"]
        amount = rng.randint(5, 100) * 100000
        d = month(0) + timedelta(days=j % 90)
        won = j < c["commitments"]
        add(
            "crm.opportunities",
            "opportunity_id investor_id fund_id stage amount close_date",
            j,
            f"C{i}",
            f"CF{f}",
            "Won" if won else ["Lost", "Negotiation", "Diligence"][j % 3],
            amount,
            str(d if won else month(c["months"] - 1)),
        )
        if not won:
            continue
        link("commitment", j, crm=f"D{j}", admin=f"K{j}")
        for system, key, inv, fund in [
            ("crm.", f"D{j}", f"C{i}", f"CF{f}"),
            (fa, f"K{j}", f"I{i}", f"F{f}"),
        ]:
            add(
                system + "commitments",
                "commitment_id investor_id fund_id commitment_date amount",
                key,
                inv,
                fund,
                str(d),
                amount,
            )
        for k in range(2):
            line = 2 * j + k
            day = d + timedelta(days=30 + 150 * k)
            add(
                fa + "capital_calls",
                "line_id commitment_id call_date due_date amount",
                line,
                f"K{j}",
                str(day),
                str(day + timedelta(days=15)),
                amount * 3 // 10,
            )
            add(
                fa + "contributions",
                "payment_id line_id payment_date amount",
                line,
                line,
                str(day + timedelta(days=10)),
                amount // 5 if k and j % 10 == 0 else amount * 3 // 10,
            )
        add(
            fa + "distributions",
            "distribution_id commitment_id distribution_date amount",
            j,
            f"K{j}",
            str(d + timedelta(days=400)),
            amount // 20,
        )
    accounts = [
        "Rent",
        "Parking",
        "Concessions",
        "Payroll",
        "Repairs",
        "Utilities",
        "Taxes",
        "Insurance",
        "Management",
        "Improvements",
        "Interest",
        "Depreciation",
    ]
    for a, name in enumerate(accounts):
        category = ["revenue"] * 3 + ["opex"] * 6 + ["capex", "financing", "other"]
        add(
            "accounting.accounts",
            "account_code account_name category",
            4000 + a * 100,
            name,
            category[a],
        )
    for i in range(c["properties"]):
        p = f"P{i}"
        acc = f"A{i + 700}"
        name = fake.last_name() + " Gardens"
        units = rng.randint(100, 400)
        rent = rng.randint(1200, 2400)
        street = fake.street_address()
        link("property", i, pm=p, accounting=acc, admin=f"H{i}")
        add(
            pm + "properties",
            "property_id property_name market_id manager_id units",
            p,
            name,
            i % 10,
            i % 15,
            units,
        )
        add(pm + "addresses", "property_id street", p, street)
        add(
            "accounting.properties",
            "property_id property_name street",
            acc,
            name.upper(),
            street.upper().replace("STREET", "ST"),
        )
        add(fa + "properties", "property_id legal_name", f"H{i}", name + " LLC")
        add(
            fa + "ownership",
            "property_id fund_id start_date end_date ownership_pct",
            f"H{i}",
            f"F{i % c['funds']}",
            "2020-01-01",
            "2099-12-31",
            100,
        )
        for m in range(c["months"]):
            day = month(m)
            scenario = i % 5 if i < c["stressed"] else -1
            occupancy = (
                [70, 94, 94, 95 - 35 * m // c["months"], 65][scenario]
                if scenario >= 0
                else rng.randint(91, 98)
            )
            occupied = units * occupancy // 100
            price = rent * (100 + 3 * (m // 12)) // 100
            add(
                pm + "occupancy",
                "property_id snapshot_date occupied_units rentable_units monthly_rent",
                p,
                str(day),
                occupied,
                units,
                price,
            )
            base = units * price
            for a, pct in enumerate([95, 3, -1, 10, 6, 5, 8, 4, 3, 5, 7, 9]):
                code = 4000 + a * 100
                budget = base * pct // 100
                actual = (
                    occupied * price if a == 0 else budget * rng.randint(90, 110) // 100
                )
                if a == 4 and scenario in (1, 4):
                    actual *= 5
                if a == 9 and i == 6:
                    actual *= 10
                if a == 0 and scenario == 2:
                    budget = budget * 120 // 100
                fields = "property_id account_code period amount"
                add("accounting.monthly_budgets", fields, acc, code, str(day), budget)
                if a < 9:
                    add(
                        "accounting."
                        + ("property_revenue" if a < 3 else "operating_expenses"),
                        fields,
                        acc,
                        code,
                        str(day),
                        actual,
                    )
                parts = 3 if a < 4 else 2
                for k in range(parts):
                    value = (actual // parts + (k < actual % parts)) * (
                        -1 if a < 3 else 1
                    )
                    add(
                        "accounting.general_ledger",
                        "transaction_id property_id account_code posting_date debit credit",
                        f"T{i}-{m}-{a}-{k}",
                        acc,
                        code,
                        day.strftime("%m/%d/%Y"),
                        max(value, 0),
                        max(-value, 0),
                    )
    truth = root / "data/ground_truth"
    truth.mkdir(parents=True, exist_ok=True)
    # An alternate accounting ID exists only in the validation mapping.
    link("property", 0, accounting="A999999")
    (truth / "mapping.json").write_text(json.dumps(tables["reference.crosswalk"]))
    tables["reference.crosswalk"].pop()
    tables["crm.contacts"].append(tables["crm.contacts"][0])
    tables["accounting.general_ledger"].append(tables["accounting.general_ledger"][0])
    for key, prop, day in [
        ("orphan", "A999999", "01/01/2024"),
        ("invalid", "A700", "02/31/2024"),
    ]:
        add(
            "accounting.general_ledger",
            "transaction_id property_id account_code posting_date debit credit",
            key,
            prop,
            4000,
            day,
            0,
            123,
        )
    for table, rows in tables.items():
        system, name = table.split(".")
        folder = root / "data/raw" / system
        folder.mkdir(parents=True, exist_ok=True)
        if system == "crm" or name in ("addresses", "funds"):
            (folder / (name + ".json")).write_text(json.dumps(rows, indent=2))
        else:
            with (folder / (name + ".csv")).open(
                "w", newline="", encoding="utf8"
            ) as stream:
                writer = csv.DictWriter(stream, fieldnames=rows[0])
                writer.writeheader()
                writer.writerows(rows)


if __name__ == "__main__":
    generate()
