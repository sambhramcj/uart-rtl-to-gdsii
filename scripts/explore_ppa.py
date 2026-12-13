#!/usr/bin/env python3
"""Explore power/performance/area by sweeping OpenLane configuration knobs.

Every combination (full grid) of the given KEY=v1,v2,... lists is run through
the flow. Example, from the repo root:

  python3 scripts/explore_ppa.py \
      --grid CLOCK_PERIOD=6,5.5,5 "SYNTH_STRATEGY=AREA 0,AREA 3,DELAY 1" \
      --out results/ppa_synth.csv

Use --dry-run first to see the plan and the estimated time (about 90 s per run).
"""
import argparse, csv, glob, itertools, json, os, shutil, subprocess, sys, time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from collect_results import collect  # noqa: E402

REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))

METRICS = ["status", "worst_setup_slack_ns", "worst_hold_slack_ns", "die_area_um2", "core_area_um2",
           "cell_area_um2", "final_util_pct", "synth_cells", "power_typ_uW", "magic_drc", "routing_drc",
           "lvs_errors", "antenna_pin", "antenna_net", "run_dir"]


def parse_value(text):
    for conv in (int, float):
        try:
            return conv(text)
        except ValueError:
            pass
    return text


def parse_grid(items):
    grid = {}
    for item in items:
        key, _, vals = item.partition("=")
        if not key or not vals:
            sys.exit(f"bad --grid item {item!r}; expected KEY=v1,v2,...")
        grid[key.strip()] = [parse_value(v.strip()) for v in vals.split(",")]
    return grid


def stage_inputs(ol_design, overrides):
    os.makedirs(os.path.join(ol_design, "src"), exist_ok=True)
    for f in glob.glob(os.path.join(REPO, "rtl", "*.v")):
        shutil.copy2(f, os.path.join(ol_design, "src"))
    shutil.copy2(os.path.join(REPO, "openlane", "uart.sdc"), os.path.join(ol_design, "src"))
    shutil.copy2(os.path.join(REPO, "openlane", "pin_order.cfg"), ol_design)
    cfg = json.load(open(os.path.join(REPO, "openlane", "config.json")))
    pdk = cfg.get("pdk::sky130*", {})
    for key, val in overrides.items():
        cfg[key] = val
        if key in pdk:          # a value in the PDK block would otherwise win
            pdk[key] = val
    json.dump(cfg, open(os.path.join(ol_design, "config.json"), "w"), indent=4)


def newest_run(ol_design, since):
    runs = [d for d in glob.glob(os.path.join(ol_design, "runs", "RUN_*")) if os.path.getmtime(d) >= since - 1]
    return max(runs, key=os.path.getmtime) if runs else None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--grid", nargs="+", required=True, help='KEY=v1,v2,...  (quote values containing spaces)')
    ap.add_argument("--out", default=os.path.join(REPO, "results", "ppa_explore.csv"))
    ap.add_argument("--openlane", default=os.environ.get(
        "OPENLANE_ROOT", os.path.expanduser("~/asic-projects/openlane1-flow")))
    ap.add_argument("--make-cmd", default="make quick_run QUICK_RUN_DESIGN=uart")
    ap.add_argument("--max-runs", type=int, default=40)
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()

    grid = parse_grid(a.grid)
    keys = list(grid)
    combos = [dict(zip(keys, vals)) for vals in itertools.product(*grid.values())]
    print(f"{len(combos)} runs, about {len(combos) * 90 / 60:.0f} minutes")
    for c in combos:
        print("  ", c)
    if a.dry_run:
        return
    if len(combos) > a.max_runs:
        sys.exit(f"{len(combos)} runs exceeds --max-runs {a.max_runs}; raise it if you really want this")

    ol_design = os.path.join(a.openlane, "designs", "uart")
    os.makedirs(os.path.dirname(a.out), exist_ok=True)
    logdir = os.path.join(REPO, "build", "ppa")
    os.makedirs(logdir, exist_ok=True)
    rows = []
    try:
        for i, combo in enumerate(combos, 1):
            print(f"\n=== run {i}/{len(combos)}: {combo} ===", flush=True)
            stage_inputs(ol_design, combo)
            t0 = time.time()
            with open(os.path.join(logdir, f"run_{i:03d}.log"), "w") as lf:
                rc = subprocess.call(a.make_cmd, shell=True, cwd=a.openlane, stdout=lf, stderr=subprocess.STDOUT)
            run = newest_run(ol_design, t0)
            row = dict(combo)
            if rc != 0 or run is None or not os.path.exists(os.path.join(run, "reports", "metrics.csv")):
                row["status"] = "FLOW_ERROR"
                print(f"  flow did not finish (exit {rc}); see build/ppa/run_{i:03d}.log")
            else:
                r = collect(run)
                pw = r["power_nom_rc"].get("Typical", {}).get("total_uW")
                row.update({
                    "status": "PASS" if r["pass"] else "FAIL",
                    "worst_setup_slack_ns": r["worst_setup_slack_ns"], "worst_hold_slack_ns": r["worst_hold_slack_ns"],
                    "die_area_um2": r["die_area_um2"], "core_area_um2": r["core_area_um2"],
                    "cell_area_um2": round(r["core_area_um2"] * r["final_util_pct"] / 100.0, 1),
                    "final_util_pct": r["final_util_pct"], "synth_cells": r["synth_cells"],
                    "power_typ_uW": round(pw, 1) if pw is not None else None,
                    "magic_drc": r["magic_drc"], "routing_drc": r["routing_drc"], "lvs_errors": r["lvs_errors"],
                    "antenna_pin": r["antenna_pin"], "antenna_net": r["antenna_net"],
                    "run_dir": os.path.basename(run),
                })
                print(f"  {row['status']}: setup {row['worst_setup_slack_ns']} ns, cell area {row['cell_area_um2']:.0f} um2, "
                      f"cells {row['synth_cells']}, power(typ) {row['power_typ_uW']} uW, {time.time()-t0:.0f}s", flush=True)
            rows.append(row)
            with open(a.out, "w", newline="") as f:
                w = csv.DictWriter(f, fieldnames=keys + METRICS, lineterminator="\n")
                w.writeheader()
                w.writerows(rows)
    finally:
        shutil.copy2(os.path.join(REPO, "openlane", "config.json"), os.path.join(ol_design, "config.json"))
    print(f"\nResults written to {a.out}")


if __name__ == "__main__":
    main()
