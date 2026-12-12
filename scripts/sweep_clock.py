#!/usr/bin/env python3
"""Sweep the clock period through the OpenLane flow and record the results.

Run from the repo root:   python3 scripts/sweep_clock.py
Each period takes about 1.5-2 minutes. Results go to results/clock_sweep.csv.
"""
import argparse, csv, glob, json, os, shutil, subprocess, sys, time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from collect_results import collect  # noqa: E402

REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))

COLUMNS = ["period_ns", "freq_mhz", "status", "worst_setup_slack_ns", "worst_hold_slack_ns",
           "wns_ns", "die_area_um2", "core_area_um2", "final_util_pct", "synth_cells",
           "power_typ_uW", "power_fast_uW", "power_slow_uW",
           "magic_drc", "routing_drc", "lvs_errors", "antenna_pin", "antenna_net", "run_dir"]


def stage_inputs(ol_design, period):
    os.makedirs(os.path.join(ol_design, "src"), exist_ok=True)
    for f in glob.glob(os.path.join(REPO, "rtl", "*.v")):
        shutil.copy2(f, os.path.join(ol_design, "src"))
    shutil.copy2(os.path.join(REPO, "openlane", "uart.sdc"), os.path.join(ol_design, "src"))
    shutil.copy2(os.path.join(REPO, "openlane", "pin_order.cfg"), ol_design)
    cfg = json.load(open(os.path.join(REPO, "openlane", "config.json")))
    cfg["CLOCK_PERIOD"] = period
    if "pdk::sky130*" in cfg:
        cfg["pdk::sky130*"]["CLOCK_PERIOD"] = period
    json.dump(cfg, open(os.path.join(ol_design, "config.json"), "w"), indent=4)


def newest_run(ol_design, since):
    runs = [d for d in glob.glob(os.path.join(ol_design, "runs", "RUN_*")) if os.path.getmtime(d) >= since - 1]
    return max(runs, key=os.path.getmtime) if runs else None


def row_from(period, res, run):
    pw = res["power_nom_rc"]
    tot = lambda c: (round(pw[c]["total_uW"], 1) if c in pw else None)
    return {
        "period_ns": period, "freq_mhz": round(1000.0 / period, 1),
        "status": "PASS" if res["pass"] else "FAIL",
        "worst_setup_slack_ns": res["worst_setup_slack_ns"], "worst_hold_slack_ns": res["worst_hold_slack_ns"],
        "wns_ns": res["wns_ns"], "die_area_um2": res["die_area_um2"], "core_area_um2": res["core_area_um2"],
        "final_util_pct": res["final_util_pct"], "synth_cells": res["synth_cells"],
        "power_typ_uW": tot("Typical"), "power_fast_uW": tot("Fastest"), "power_slow_uW": tot("Slowest"),
        "magic_drc": res["magic_drc"], "routing_drc": res["routing_drc"], "lvs_errors": res["lvs_errors"],
        "antenna_pin": res["antenna_pin"], "antenna_net": res["antenna_net"], "run_dir": os.path.basename(run),
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--periods", type=float, nargs="+",
                    default=[20, 15, 12, 10, 8, 7, 6, 5.5, 5, 4.5, 4])
    ap.add_argument("--openlane", default=os.environ.get(
        "OPENLANE_ROOT", os.path.expanduser("~/asic-projects/openlane1-flow")))
    ap.add_argument("--make-cmd", default="make quick_run QUICK_RUN_DESIGN=uart")
    ap.add_argument("--out", default=os.path.join(REPO, "results", "clock_sweep.csv"))
    ap.add_argument("--stop-after-fails", type=int, default=2,
                    help="stop once this many consecutive periods fail (default 2)")
    a = ap.parse_args()

    ol_design = os.path.join(a.openlane, "designs", "uart")
    os.makedirs(os.path.dirname(a.out), exist_ok=True)
    logdir = os.path.join(REPO, "build", "sweep")
    os.makedirs(logdir, exist_ok=True)

    rows, fails = [], 0
    try:
        for period in a.periods:
            tag = f"{period:g}".replace(".", "p")
            print(f"\n=== clock period {period:g} ns ({1000/period:.0f} MHz) ===", flush=True)
            stage_inputs(ol_design, period)
            t0 = time.time()
            with open(os.path.join(logdir, f"period_{tag}ns.log"), "w") as lf:
                rc = subprocess.call(a.make_cmd, shell=True, cwd=a.openlane, stdout=lf, stderr=subprocess.STDOUT)
            run = newest_run(ol_design, t0)
            if rc != 0 or run is None or not os.path.exists(os.path.join(run, "reports", "metrics.csv")):
                print(f"  flow did not finish (exit {rc}); see build/sweep/period_{tag}ns.log")
                rows.append({"period_ns": period, "freq_mhz": round(1000.0 / period, 1), "status": "FLOW_ERROR"})
                fails += 1
            else:
                res = collect(run)
                row = row_from(period, res, run)
                rows.append(row)
                print(f"  {row['status']}: setup slack {row['worst_setup_slack_ns']} ns, "
                      f"hold slack {row['worst_hold_slack_ns']} ns, power(typ) {row['power_typ_uW']} uW, "
                      f"{time.time()-t0:.0f}s", flush=True)
                fails = fails + 1 if row["status"] != "PASS" else 0
            with open(a.out, "w", newline="") as f:
                w = csv.DictWriter(f, fieldnames=COLUMNS, lineterminator="\n")
                w.writeheader()
                w.writerows(rows)
            if fails >= a.stop_after_fails:
                print(f"\nStopping: {fails} consecutive periods failed.")
                break
    finally:
        # put the repo's real config back so a later `make flow` uses the normal clock
        shutil.copy2(os.path.join(REPO, "openlane", "config.json"), os.path.join(ol_design, "config.json"))

    passing = [r for r in rows if r["status"] == "PASS"]
    if passing:
        best = min(passing, key=lambda r: r["period_ns"])
        print(f"\nFastest passing period: {best['period_ns']:g} ns "
              f"({best['freq_mhz']} MHz), run {best['run_dir']}")
    print(f"Results written to {a.out}")


if __name__ == "__main__":
    main()
