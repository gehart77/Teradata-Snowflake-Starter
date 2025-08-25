# Teradata → Snowflake Migration — Starter Repo

This repo gives you a working scaffold to run a wave-based migration with a small set of AI agents.
It includes prompts, DQ templates, and skeleton scripts. Wire these to your scheduler and secrets store.

## Contents
- `agents/` — prompt specs for each agent
- `templates/` — Snowflake DDL, DQ checks, reconciliation report queries
- `scripts/` — extraction/loading and simple validation harness
- `config/` — inventory queries and sample planning sheet
- `docs/` — ADR + runbook templates

## Quick start
1. Create a new Git repo and copy this content into it.
2. Fill `config/connection.example.json` with your endpoints and move a real copy to your secrets store.
3. Run `python scripts/move_data.py --help` to see the staged load pattern.
4. Use `templates/dq_checks.sql` and `templates/reconciliation_report.sql` to validate a target table.
5. Capture decisions in `docs/adr-template.md` and plan a cutover with `docs/cutover-runbook.md`.

_Last updated: 2025-08-25_
