#!/usr/bin/env python3
"""Summarise one OpenLane 1 run: timing per corner, power, area, DRC/LVS/antenna.

Usage:
  collect_results.py RUN_DIR                  print a Markdown summary
  collect_results.py RUN_DIR --json out.json  also save the numbers as JSON
  collect_results.py RUN_DIR --copy-to DIR    also copy key deliverables + SHA256SUMS
"""
import argparse, csv, glob, hashlib, json, os, re, shutil, sys

LIB_CORNERS = ("Fastest", "Typical", "Slowest")


def read(path):
    try:
        with open(path, errors="replace") as f:
            return f.read()
    except OSError:
        return ""


def num(s):
    try:
        return float(s)
    except (TypeError, ValueError):
        return None


def parse_metrics(run):
    path = os.path.join(run, "reports", "metrics.csv")
    if not os.path.exists(path):
        return {}
    rows = list(csv.reader(open(path, newline="")))
    return dict(zip(rows[0], rows[1])) if len(rows) > 1 else {}


def parse_slacks(rcx_dirs):
    """worst setup/hold slack for each library corner, taken over all RC extractions."""
    setup = {c: [] for c in LIB_CORNERS}
    hold = {c: [] for c in LIB_CORNERS}
    pat = re.compile(r"worst slack corner (\w+):\s*([-\d.]+)")
    for d in rcx_dirs:
        for fname, store in (("multi_corner_sta.max.rpt", setup), ("multi_corner_sta.min.rpt", hold)):
            for corner, val in pat.findall(read(os.path.join(d, fname))):
                if corner in store and num(val) is not None:
                    store[corner].append(float(val))
    return ({c: min(v) if v else None for c, v in setup.items()},
            {c: min(v) if v else None for c, v in hold.items()})


def parse_summary(rcx_dirs):
    """wns/tns and the worst setup/hold slack across the RC extractions."""
    wns, tns, setup, hold = [], [], [], []
    for d in rcx_dirs:
        t = read(os.path.join(d, "multi_corner_sta.summary.rpt"))
        for key, store in (("wns", wns), ("tns", tns)):
            m = re.search(r"^%s\s+([-\d.]+)" % key, t, re.M)
            if m:
                store.append(float(m.group(1)))
        m = re.search(r"-max \(Setup\)\s*=+\s*worst slack\s+([-\d.]+)", t)
        if m:
            setup.append(float(m.group(1)))
        m = re.search(r"-min \(Hold\)\s*=+\s*worst slack\s+([-\d.]+)", t)
        if m:
            hold.append(float(m.group(1)))
    f = lambda v, fn: fn(v) if v else None
    return f(wns, min), f(tns, min), f(setup, min), f(hold, min)


def parse_power(rcx_dir):
    """Total power per library corner (microwatts) from multi_corner_sta.power.rpt."""
    text = read(os.path.join(rcx_dir, "multi_corner_sta.power.rpt"))
    out = {}
    parts = re.split(r"=+\s+(\w+) Corner\s+=+", text)
    for i in range(1, len(parts) - 1, 2):
        corner, body = parts[i], parts[i + 1]
        m = re.search(r"^Total\s+(\S+)\s+(\S+)\s+(\S+)\s+(\S+)", body, re.M)
        if not m:
            continue
        internal, switching, leakage, total = (num(x) for x in m.groups())
        clk = re.search(r"^Clock\s+\S+\s+\S+\s+\S+\s+\S+\s+([\d.]+)%", body, re.M)
        seq = re.search(r"^Sequential\s+\S+\s+\S+\s+\S+\s+\S+\s+([\d.]+)%", body, re.M)
        out[corner] = {
            "total_uW": total * 1e6, "internal_uW": internal * 1e6,
            "switching_uW": switching * 1e6, "leakage_uW": leakage * 1e6,
            "clock_pct": num(clk.group(1)) if clk else None,
            "sequential_pct": num(seq.group(1)) if seq else None,
        }
    return out


def parse_skew(rcx_dir):
    m = re.search(r"([-\d.]+)\s+setup skew", read(os.path.join(rcx_dir, "multi_corner_sta.skew.rpt")))
    return float(m.group(1)) if m else None


def klayout_status(log):
    """True = clean, False = violations reported, None = not stated in the log."""
    if "No KLayout DRC violations" in log:
        return True
    if "KLayout DRC violations" in log:
        return False
    return None


def collect(run):
    run = run.rstrip("/")
    met = parse_metrics(run)
    rcx = sorted(glob.glob(os.path.join(run, "reports", "signoff", "*-sta-rcx_*")))
    nom = [d for d in rcx if d.endswith("rcx_nom")]
    nom_dir = nom[0] if nom else (rcx[0] if rcx else "")
    setup_by, hold_by = parse_slacks(rcx)
    wns, tns, setup_w, hold_w = parse_summary(rcx)
    log = read(os.path.join(run, "openlane.log"))
    gf = lambda k: num(met.get(k))
    gi = lambda k: int(gf(k)) if gf(k) is not None else None
    r = {
        "run": os.path.basename(run),
        "clock_period_ns": gf("CLOCK_PERIOD"),
        "core_util_target": gf("FP_CORE_UTIL"),
        "die_area_um2": (gf("DIEAREA_mm^2") or 0) * 1e6 or None,
        "core_area_um2": gf("CoreArea_um^2"),
        "final_util_pct": gf("Final_Util"),
        "synth_cells": gi("synth_cell_count"),
        "total_cells_incl_physical": gi("TotalCells"),
        "setup_slack_by_corner_ns": setup_by,
        "hold_slack_by_corner_ns": hold_by,
        "worst_setup_slack_ns": setup_w,
        "worst_hold_slack_ns": hold_w,
        "wns_ns": wns, "tns_ns": tns,
        "setup_skew_ns": parse_skew(nom_dir) if nom_dir else None,
        "power_nom_rc": parse_power(nom_dir) if nom_dir else {},
        "magic_drc": gi("Magic_violations"),
        "routing_drc": gi("tritonRoute_violations"),
        "klayout_drc_clean": klayout_status(log),
        "lvs_errors": gi("lvs_total_errors"),
        "antenna_pin": gi("pin_antenna_violations"),
        "antenna_net": gi("net_antenna_violations"),
        "flow_complete": ("Flow complete" in log) or ("completed" in str(met.get("flow_status", "")).lower()),
    }
    clean = lambda v: v == 0
    r["timing_met"] = (r["worst_setup_slack_ns"] is not None and r["worst_setup_slack_ns"] >= 0
                       and r["worst_hold_slack_ns"] is not None and r["worst_hold_slack_ns"] >= 0
                       and (r["wns_ns"] or 0) >= 0)
    r["physical_clean"] = (clean(r["magic_drc"]) and clean(r["routing_drc"]) and clean(r["lvs_errors"])
                           and clean(r["antenna_pin"]) and clean(r["antenna_net"]) and r["klayout_drc_clean"] is not False)
    r["pass"] = bool(r["flow_complete"] and r["timing_met"] and r["physical_clean"])
    return r


def fmt(v, nd=2):
    return "n/a" if v is None else (f"{v:.{nd}f}" if isinstance(v, float) else str(v))


def markdown(r):
    ky = {True: "yes", False: "NO", None: "not reported"}[r["klayout_drc_clean"]]
    L = []
    L.append(f"### Run {r['run']}  (clock {fmt(r['clock_period_ns'])} ns)")
    L.append("")
    L.append(f"- Result: **{'PASS' if r['pass'] else 'FAIL'}** "
             f"(timing met: {r['timing_met']}, physically clean: {r['physical_clean']}, flow complete: {r['flow_complete']})")
    L.append(f"- Die area {fmt(r['die_area_um2'], 0)} um2, core area {fmt(r['core_area_um2'], 0)} um2, "
             f"final utilisation {fmt(r['final_util_pct'], 1)}%, {r['synth_cells']} synthesized cells")
    L.append(f"- Magic DRC {r['magic_drc']}, routing DRC {r['routing_drc']}, KLayout DRC clean: {ky}, "
             f"LVS errors {r['lvs_errors']}, antenna (pin/net) {r['antenna_pin']}/{r['antenna_net']}")
    L.append(f"- WNS {fmt(r['wns_ns'])} ns, TNS {fmt(r['tns_ns'])} ns, setup clock skew {fmt(r['setup_skew_ns'])} ns")
    L.append("")
    L.append("| Library corner | Worst setup slack (ns) | Worst hold slack (ns) | Total power, nom RC (uW) |")
    L.append("|---|---|---|---|")
    for c in LIB_CORNERS:
        p = r["power_nom_rc"].get(c, {}).get("total_uW")
        L.append(f"| {c} | {fmt(r['setup_slack_by_corner_ns'][c])} | {fmt(r['hold_slack_by_corner_ns'][c])} | {fmt(p, 1)} |")
    L.append("")
    L.append("Power is a vectorless estimate (default switching activity), not derived from simulation.")
    return "\n".join(L)


def copy_deliverables(run, dest):
    os.makedirs(dest, exist_ok=True)
    wanted = [
        ("results/final/gds/*.gds", ""), ("results/final/def/*.def", ""), ("results/final/lef/*.lef", ""),
        ("results/final/verilog/gl/*.v", ""), ("results/final/sdc/*.sdc", ""),
        ("reports/metrics.csv", ""), ("reports/manufacturability.rpt", "reports"),
        ("reports/signoff/drc.rpt", "reports"), ("reports/signoff/*lvs.rpt", "reports"),
        ("reports/signoff/41-antenna_violators.rpt", "reports"),
        ("warnings.log", "reports"),
    ]
    for pattern, sub in wanted:
        for f in glob.glob(os.path.join(run, pattern)):
            os.makedirs(os.path.join(dest, sub), exist_ok=True)
            shutil.copy2(f, os.path.join(dest, sub, os.path.basename(f)))
    for d in glob.glob(os.path.join(run, "reports", "signoff", "*-sta-rcx_*")):
        rc = d.rsplit("rcx_", 1)[1]
        out = os.path.join(dest, "reports", "sta_rc_" + rc)
        os.makedirs(out, exist_ok=True)
        for name in ("multi_corner_sta.summary.rpt", "multi_corner_sta.power.rpt", "multi_corner_sta.skew.rpt"):
            if os.path.exists(os.path.join(d, name)):
                shutil.copy2(os.path.join(d, name), out)
    # anonymise the home directory in text files, then checksum everything
    home = os.path.expanduser("~")
    for root, _, files in os.walk(dest):
        for n in files:
            p = os.path.join(root, n)
            if n.endswith((".rpt", ".log", ".csv", ".sdc", ".v", ".def", ".lef")):
                t = read(p)
                if home in t:
                    open(p, "w").write(t.replace(home, "/home/user"))
    lines = []
    for root, _, files in sorted(os.walk(dest)):
        for n in sorted(files):
            if n == "SHA256SUMS.txt":
                continue
            p = os.path.join(root, n)
            lines.append(f"{hashlib.sha256(open(p, 'rb').read()).hexdigest()}  ./{os.path.relpath(p, dest)}")
    open(os.path.join(dest, "SHA256SUMS.txt"), "w").write("\n".join(lines) + "\n")


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("run_dir")
    ap.add_argument("--json")
    ap.add_argument("--copy-to")
    a = ap.parse_args()
    res = collect(a.run_dir)
    print(markdown(res))
    if a.json:
        json.dump(res, open(a.json, "w"), indent=2)
    if a.copy_to:
        copy_deliverables(a.run_dir.rstrip("/"), a.copy_to)
        print(f"\nCopied deliverables to {a.copy_to}")
