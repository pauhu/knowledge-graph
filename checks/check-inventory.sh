#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails an inventory row with a blank database, table, owner, key or retrieval time.
f=inventory.tsv
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
/^#/ || /^[[:space:]]*$/ { next }
!h {
  h = 1; n = split("database table owner key retrieved_at", w, " ")
  for (i = 1; i <= NF; i++) c[$i] = i
  for (k = 1; k <= n; k++) if (!(w[k] in c)) { print "FAIL: " FILENAME " has no " w[k] " column"; exit 1 }
  next
}
{
  for (k = 1; k <= n; k++) if ($(c[w[k]]) == "") { printf "FAIL: %s line %d has a blank %s (use open for no owner)\n", FILENAME, NR, w[k]; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
