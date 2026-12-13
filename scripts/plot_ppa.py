#!/usr/bin/env python3
"""Plot power/performance/area results from explore_ppa.py CSV files.

Usage: plot_ppa.py OUT_PREFIX IN1.csv [IN2.csv ...] [--color KEY]

Writes OUT_PREFIX_freq_area.png and OUT_PREFIX_freq_power.png and prints a
Markdown table of the Pareto-optimal passing configurations
(higher frequency, smaller cell area, lower power).
Needs matplotlib.
"""
import argparse, csv
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

ap = argparse.ArgumentParser()
ap.add_argument("prefix")
ap.add_argument("csvs", nargs="+")
ap.add_argument("--color", help="column to colour points by (default: auto)")
ap.add_argument("--area", default="cell_area_um2", help="area column to plot: cell_area_um2, core_area_um2 or die_area_um2")
a = ap.parse_args()

META = {"status", "worst_setup_slack_ns", "worst_hold_slack_ns", "die_area_um2", "core_area_um2", "cell_area_um2",
        "final_util_pct", "synth_cells", "power_typ_uW", "magic_drc", "routing_drc", "lvs_errors",
        "antenna_pin", "antenna_net", "run_dir"}

rows = []
for path in a.csvs:
    with open(path, newline="") as f:
        rows += list(csv.DictReader(f))

def num(r, k):
    try:
        return float(r[k])
    except (KeyError, ValueError, TypeError):
        return None

knobs = [k for k in rows[0].keys() if k not in META and k != "freq_mhz"]
for r in rows:
    p = num(r, "CLOCK_PERIOD") or num(r, "period_ns")
    r["_freq"] = 1000.0 / p if p else None
    r["_area"] = num(r, a.area) or num(r, "die_area_um2")
    r["_power"] = num(r, "power_typ_uW")
    r["_label"] = ", ".join(f"{k}={r[k]}" for k in knobs if k not in ("CLOCK_PERIOD", "period_ns"))
rows = [r for r in rows if r["_freq"] and r["_area"] is not None and r["status"] in ("PASS", "FAIL")]

colour_key = a.color or next((k for k in knobs if k not in ("CLOCK_PERIOD", "period_ns")), None)
groups = sorted({r.get(colour_key, "all") for r in rows}) if colour_key else ["all"]
cmap = plt.get_cmap("tab10")

def scatter(ykey, ylabel, fname, title):
    fig, ax = plt.subplots(figsize=(8, 5))
    for i, g in enumerate(groups):
        for status, marker, alpha in (("PASS", "o", 1.0), ("FAIL", "x", 0.6)):
            pts = [r for r in rows if r["status"] == status and (colour_key is None or r.get(colour_key) == g)]
            if pts:
                ax.scatter([r["_freq"] for r in pts], [r[ykey] for r in pts], marker=marker, alpha=alpha,
                           color=cmap(i % 10), s=55,
                           label=f"{colour_key}={g}" if status == "PASS" else None)
    ax.set_xlabel("target frequency (MHz)   o = timing met, x = timing missed")
    ax.set_ylabel(ylabel)
    ax.set_title(title)
    ax.grid(alpha=0.25)
    if colour_key:
        ax.legend(fontsize=8, loc="center left", bbox_to_anchor=(1.01, 0.5))
    fig.tight_layout()
    fig.savefig(fname, dpi=150, bbox_inches="tight")
    print("wrote", fname)

scatter("_area", f"{a.area} (um2)", f"{a.prefix}_freq_area.png", f"Frequency vs {a.area}")
scatter("_power", "typical-corner power, vectorless estimate (uW)", f"{a.prefix}_freq_power.png",
        "Frequency vs power")

# Pareto front among passing runs: maximise frequency, minimise area and power
ok = [r for r in rows if r["status"] == "PASS" and r["_power"] is not None]
def dominates(x, y):
    ge = x["_freq"] >= y["_freq"] and x["_area"] <= y["_area"] and x["_power"] <= y["_power"]
    gt = x["_freq"] > y["_freq"] or x["_area"] < y["_area"] or x["_power"] < y["_power"]
    return ge and gt
front = [r for r in ok if not any(dominates(o, r) for o in ok)]
front.sort(key=lambda r: -r["_freq"])
print("\nPareto-optimal passing configurations (frequency up, area and power down):\n")
print("| Frequency | Period | Config | Area | Typical power | Setup slack |")
print("|---|---|---|---|---|---|")
for r in front:
    period = 1000.0 / r["_freq"]
    print(f"| {r['_freq']:.0f} MHz | {period:.2f} ns | {r['_label'] or '-'} | {r['_area']:.0f} um2 | "
          f"{r['_power']:.0f} uW | {float(r['worst_setup_slack_ns']):+.2f} ns |")
