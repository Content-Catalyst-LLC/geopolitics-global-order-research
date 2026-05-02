#!/usr/bin/env python3
"""
Export geopolitical conflict and system timeline records from a SQLite database.

Usage:
    python3 python/timeline_export.py --db geopolitics_global_order.db --output outputs/geopolitical-timeline.md
"""

from __future__ import annotations

import argparse
import sqlite3
from pathlib import Path


def fetch_timeline(db_path: Path) -> list[sqlite3.Row]:
    """Fetch conflict and system timeline records."""
    if not db_path.exists():
        raise FileNotFoundError(f"Database not found: {db_path}")

    connection = sqlite3.connect(db_path)
    connection.row_factory = sqlite3.Row

    try:
        return list(
            connection.execute(
                """
                SELECT
                    start_year,
                    end_year,
                    status,
                    region_name,
                    title,
                    primary_actors,
                    source_focus,
                    notes
                FROM v_conflict_timeline
                ORDER BY start_year ASC, title ASC;
                """
            )
        )
    finally:
        connection.close()


def write_markdown(rows: list[sqlite3.Row], output_path: Path) -> None:
    """Write the timeline as Markdown."""
    output_path.parent.mkdir(parents=True, exist_ok=True)

    with output_path.open("w", encoding="utf-8") as file:
        file.write("# Geopolitical Timeline\n\n")
        file.write("| Start | End | Status | Region | Title | Primary Actors | Source Focus |\n")
        file.write("|---:|---:|---|---|---|---|---|\n")

        for row in rows:
            end_year = row["end_year"] if row["end_year"] is not None else "ongoing"
            file.write(
                "| {start} | {end} | {status} | {region} | {title} | {actors} | {source_focus} |\n".format(
                    start=row["start_year"],
                    end=end_year,
                    status=row["status"],
                    region=row["region_name"] or "",
                    title=row["title"],
                    actors=(row["primary_actors"] or "").replace("|", "\\|"),
                    source_focus=(row["source_focus"] or "").replace("|", "\\|"),
                )
            )


def main() -> None:
    parser = argparse.ArgumentParser(description="Export geopolitical timeline records.")
    parser.add_argument("--db", required=True, help="Path to SQLite database.")
    parser.add_argument("--output", default="outputs/geopolitical-timeline.md", help="Markdown output path.")
    args = parser.parse_args()

    db_path = Path(args.db)
    output_path = Path(args.output)

    rows = fetch_timeline(db_path)
    write_markdown(rows, output_path)

    print(f"Exported {len(rows)} timeline records to {output_path}")


if __name__ == "__main__":
    main()
