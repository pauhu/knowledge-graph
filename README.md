# Pauhu Knowledge Graph

Knowledge graph method: a read-only graph over your databases, every fact traced to its row. Free developer key via GitHub.

This repository is a base pack: the open method in [METHOD.md](METHOD.md), plus everything an AI coding assistant needs to connect to the Pauhu demo backend over MCP. Fork it and build your own expansion pack.

## Quickstart

1. Get a free Pauhu developer key by signing in with GitHub at https://api.pauhu.dev/v1/dev/github/start (terms: https://pauhu.dev/developer-terms/). Free, 90 days, 50 requests a day (reset 00:00 UTC), at most 5 a minute.
2. Set it in your own environment: `export PAUHU_DEV_KEY=...`
3. Run one example: `bash examples/quickstart.sh`, `node examples/quickstart.mjs` or `python3 examples/quickstart.py`. Without a key, each stops and says where to get one.
4. To connect an AI assistant, use `examples/mcp-config.json` or `server.json`. Instructions for agents are in [AGENTS.md](AGENTS.md).

## The Method

[METHOD.md](METHOD.md) is a step-by-step method you can run with your own tools, with checkable acceptance criteria and what each check does and does not prove.

## Utensils

Empty templates and checks for the files the method names. Each check prints PASS, FAIL or SKIP and exits 1 only on FAIL. SKIP means the record has no entries yet, so nothing was verified; on an empty template a PASS means there was no record to fail, not that the work was done. A check proves record format and links, not that the method is complete, and it never runs a test or reads a served copy.

- `inventory.tsv`: one row per source table with database, owner (`open` if none), key and retrieval time.
- `mapping.yaml`: node and edge types, each naming its source table and key (`extract/TEMPLATE.md` is a note, not checked).
- `extract/`: one extract script per source, each writing a source id on every fact.
- `trace/`: one trace report per build with its untraceable count (`trace/TEMPLATE.md`).
- `conflicts.tsv`: facts where sources disagree, with both sources and dates.
- `refresh.log`: one entry per refresh with added, changed and removed counts.
- `checks/check-inventory.sh`: fails an inventory row with a blank field.
- `checks/check-mapping.sh`: fails a type with no source table or key, or a table missing from the inventory.
- `checks/check-extract.sh`: fails an extract script that does not name source_id.
- `checks/check-trace.sh`: fails a trace report whose untraceable count is not zero.
- `checks/check-conflicts.sh`: fails a conflict row with a blank source, date or fact id.
- `checks/check-refresh.sh`: fails a refresh entry with a bad date or a non-whole count.
- `.github/workflows/checks.yml`: runs every script in `checks/` on push.

## The Pauhu Menu

This repository is one item on [the Pauhu Menu](https://github.com/pauhu), which lists every Pauhu repository and the developer key terms in one place.

## Build Your Own Expansion Pack

Fork this base pack and add your own tools; see [EXTENDING.md](EXTENDING.md). Keep the LICENSE and NOTICE files.

## Licence

METHOD.md is licensed under CC BY 4.0, with credit to Pauhu Ltd. Every other file in this repository, including code, configuration, README.md, AGENTS.md and llms.txt, is licensed under the Apache License 2.0 ([LICENSE](LICENSE), [NOTICE](NOTICE)).

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd.
