#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a node or edge type with no source table or key, or a source table missing from inventory.tsv.
f=mapping.yaml
inv=inventory.tsv
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
[ -f "$inv" ] || { echo "FAIL: $inv is missing"; exit 1; }
tables=$(awk -F'\t' '/^#/ || /^[[:space:]]*$/ { next } !h { h = 1; for (i = 1; i <= NF; i++) if ($i == "table") c = i; next } { print $c }' "$inv")
awk -v tabs="$tables" '
BEGIN { n = split(tabs, tt, "\n"); for (i = 1; i <= n; i++) if (tt[i] != "") ok[tt[i]] = 1 }
function chk() {
  if (bad || blk == "" || blk ~ /</) return
  if (st == "" || kk == "") { bad = 1; print "FAIL: " blk " needs source_table and key"; exit 1 }
  if (!(st in ok)) { bad = 1; print "FAIL: " blk " points at table " st " that is not in inventory.tsv"; exit 1 }
}
/^  - type:/ { chk(); blk = $0; sub(/^  - type:[ \t]*/, "", blk); st = ""; kk = ""; next }
/^    source_table:/ { st = $0; sub(/^    source_table:[ \t]*/, "", st); next }
/^    key:/ { kk = $0; sub(/^    key:[ \t]*/, "", kk); next }
END { chk() }' "$f" || exit 1
echo "PASS: $f"
