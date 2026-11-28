#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a trace report whose untraceable count is not exactly zero or is not a whole number.
[ -d trace ] || { echo "FAIL: trace/ is missing"; exit 1; }
for f in trace/*.md; do
  [ -e "$f" ] || continue
  case "$f" in trace/TEMPLATE.md) continue ;; esac
  n=$(sed -n 's/^Untraceable count (whole number):[[:space:]]*//p' "$f" | sed -n 1p)
  case "$n" in ''|*[!0-9]*) echo "FAIL: $f has no whole-number untraceable count"; exit 1 ;; esac
  [ "$n" -eq 0 ] || { echo "FAIL: $f reports $n untraceable facts"; exit 1; }
done
echo "PASS: trace/"
