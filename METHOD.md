# Knowledge Graph: An Open Method

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd. Free to use, copy and adapt under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), with credit to Pauhu Ltd.

A practical method for building a read-only graph of entities and relations over databases you already run. Every node and
every edge is traced to the source row it came from. The graph never writes back to the source.

## The method

Work through the steps in order. A fact that cannot be traced to a source row is not put into the graph.

## 1. Connect read-only

Connect with an account that has read permission and no write permission. Check the permission on the database side, not
only in the script. Keep the connection string out of the repository.

Accept when:

- a test write with the account fails on the database;
- the connection string is read from the environment at run time and is not in any file in the repository.

## 2. Inventory the sources

For each database, list the schemas or tables used, the owner, the key columns, the retrieval time and a version or
last-updated date where one exists.

Accept when:

- every table the graph reads has an inventory line;
- a table with no owner is listed as open, and no fact from it is marked as verified.

## 3. Write the mapping

Define node types and edge types in one mapping file. Each mapping names its source table, its key column and the columns
that become properties. A column with no mapping is not read.

Accept when:

- every node and edge type names a source table and key;
- a script fails when a mapping points at a table or column that does not exist.

## 4. Extract with the source id on every fact

When a node or edge is created, it stores the database name, the table, the key value and the row version or hash. A
node that has no source id is rejected at load time.

Accept when:

- a sample of 100 nodes and edges all carry a source id;
- a load with a deliberately missing source id is refused.

## 5. Trace every fact

A trace script takes each fact in the graph and reads its source row again. It checks the row exists and the stored value
matches. Any fact that cannot be traced to exactly one row is reported and removed from the published graph until fixed.

Accept when:

- the trace report shows zero untraceable facts on the build;
- a fact whose source value was changed on purpose is caught by the trace.

## 6. Keep conflicts visible

When two sources disagree about the same entity, store both facts, each with its source and date. Do not merge them silently.
A merge rule, if needed, is written down and applied in the query, with the rule named in the result.

Accept when:

- a planted conflict shows up as two facts in the graph;
- every merged answer names the rule that merged it.

## 7. Query returns the rows behind it

Every query result lists the source rows that produced it. A user who asks for a fact sees where it came from and when that
row was last updated.

Accept when:

- a query result includes the table, key and row version for each returned fact;
- a result with no source rows is refused, not shown empty.

## 8. Refresh and remove

Re-extract on a fixed schedule. When a source row is deleted, the graph facts that depend on it are removed on the next
refresh. The refresh log records what was added, changed and removed.

Accept when:

- a deleted test row disappears from the graph on the next refresh;
- the refresh log counts match the changes made.

## What each check proves and does not prove

- The read-only test proves the account cannot write to the database. It does not prove the database is well secured in
  other ways.
- The source-id check proves every fact names a row. It does not prove the row is true.
- The trace check proves each fact still matches its row at build time. It does not prove the row was correct when entered.
- The conflict rule proves disagreements are shown, not hidden. It does not prove which source is right.
- The refresh check proves deleted rows leave the graph. It does not prove the refresh ran on time without an outage.
- The inventory proves which tables were read. It does not prove those tables cover the whole business.

## Done means

Done means: the account is read-only and tested, every source has an inventory line with an owner, the mapping file covers
every node and edge type, every fact carries a source id, the trace report shows zero untraceable facts, conflicts are kept
visible, every query lists its rows, and the refresh log matches the changes. A graph whose facts cannot be walked back to
rows is not done.

## Files to keep in the repo

    inventory.tsv      one row per source table: database, owner, key, last updated
    mapping.yaml       node and edge types, with source table, key and properties
    extract/           the extract scripts, one per source
    trace/             the trace report per build, with the untraceable count
    conflicts.tsv     facts where sources disagree, with both sources and dates
    refresh.log        one entry per refresh: added, changed and removed counts

## Using Pauhu with this method

Pauhu is a modular AI system whose parts fit this method. It does not replace the source rows or the trace. Where a part
supports it, an answer carries a source citation, its version date, the time it was retrieved and a receipt. Those records
help you trace where a fact came from. They do not prove the fact true.
