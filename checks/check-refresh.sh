#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a refresh entry with a non-ISO date or a count that is not a whole number.
f=refresh.log
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
/^#/ || /^[[:space:]]*$/ { next }
!h { h = 1; next }
{
  if ($1 !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/) { printf "FAIL: %s line %d has no ISO date\n", FILENAME, NR; exit 1 }
  for (i = 2; i <= 4; i++) if ($i !~ /^[0-9]+$/) { printf "FAIL: %s line %d has a count that is not whole\n", FILENAME, NR; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
