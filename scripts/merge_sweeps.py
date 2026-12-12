#!/usr/bin/env python3
"""Merge several clock-sweep CSVs into one, sorted by period (slowest first).

Usage: merge_sweeps.py OUT.csv IN1.csv IN2.csv ...
If the same period appears more than once, the later file wins.
"""
import csv
import sys

out, ins = sys.argv[1], sys.argv[2:]
rows, fields = {}, None
for path in ins:
    with open(path, newline="") as f:
        rd = csv.DictReader(f)
        fields = fields or rd.fieldnames
        for r in rd:
            rows[float(r["period_ns"])] = r

with open(out, "w", newline="") as f:
    w = csv.DictWriter(f, fieldnames=fields, lineterminator="\n")
    w.writeheader()
    for p in sorted(rows, reverse=True):
        r = rows[p]
        for k in ("power_typ_uW", "power_fast_uW", "power_slow_uW"):
            if r.get(k):
                r[k] = round(float(r[k]), 1)
        w.writerow(r)
print(f"wrote {out}: {len(rows)} periods")
