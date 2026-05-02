# Geopolitics & Global Order Research

A companion research infrastructure repository for the Geopolitics & Global Order knowledge series.

This repository supports structured research on regions, actors, alliances, institutions, conflicts, strategic concepts, source hierarchy, timelines, and article-roadmap planning. It is designed for geopolitical scholarship and structured editorial planning rather than computational science.

SQL is the backbone. CSV files provide maintainable reference data. Python is used only for lightweight exports, audits, and timeline maintenance.

## Repository Structure

- articles/geopolitics-global-order/ — Article planning notes and pillar support
- data/ — CSV source data for regions, actors, institutions, alliances, conflicts, concepts, sources, and planned articles
- docs/ — Methodology, source hierarchy, citation style, actor-region framework, article template, and licensing notes
- sql/ — Schema, seed data, and research views
- python/ — Lightweight export, source-audit, and timeline utilities
- notebooks/ — Optional exploratory notebooks
- outputs/ — Generated roadmap, source-audit, and timeline outputs

## Intended Uses

- Maintain a structured article roadmap for the Geopolitics & Global Order pillar.
- Track regions, actors, institutions, alliances, conflicts, and strategic concepts.
- Preserve source hierarchy for official documents, institutional sources, datasets, scholarship, think-tank reports, and journalism.
- Support SQL-based mapping between actors, regions, institutions, conflicts, and planned articles.
- Export article-roadmap and timeline files for editorial planning.
- Audit source records for missing URLs, missing source types, and incomplete metadata.

## Research Philosophy

Geopolitics should not be treated as shallow commentary or deterministic prediction. This repository supports disciplined, source-aware geopolitical research that connects power, institutions, geography, history, political economy, technology, environmental stress, and global inequality.

The repository foregrounds:

- Historical context
- Colonial and imperial legacies
- Unequal sovereignty
- Selective enforcement
- Global South perspectives
- Nonalignment and strategic autonomy
- Dependency and world-systems analysis
- Material infrastructures of power
- Institutional legitimacy and hierarchy
- Regional specificity

## Legal and Source Materials Policy

Official documents, treaties, institutional reports, defense strategies, datasets, speeches, and public records should generally be linked to authoritative sources rather than republished in full. This repository stores metadata, citations, source notes, and research structure.

## Quick Start with SQLite

Create a local SQLite database:

sqlite3 geopolitics_global_order.db < sql/schema.sql
sqlite3 geopolitics_global_order.db < sql/seed_geopolitics_global_order.sql
sqlite3 geopolitics_global_order.db < sql/views.sql

Export the article roadmap:

python3 python/export_article_roadmap.py --db geopolitics_global_order.db --output outputs/article-roadmap.md

Run a source audit:

python3 python/source_audit.py --data-dir data --output outputs/source-audit.md

Export a conflict and timeline overview:

python3 python/timeline_export.py --db geopolitics_global_order.db --output outputs/geopolitical-timeline.md

## License

Code, SQL, and repository infrastructure are released under the MIT License. Original documentation and metadata are covered by the content license described in CONTENT_LICENSE.md. Official source materials remain the property of their respective institutions and should be cited and linked from authoritative sources.
