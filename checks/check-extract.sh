#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails an extract script that does not name source_id, so its facts could carry no source row.
[ -d extract ] || { echo "FAIL: extract/ is missing"; exit 1; }
for f in extract/*.sh; do
  [ -e "$f" ] || continue
  grep -q 'source_id' "$f" || { echo "FAIL: $f does not name source_id"; exit 1; }
done
echo "PASS: extract/"
