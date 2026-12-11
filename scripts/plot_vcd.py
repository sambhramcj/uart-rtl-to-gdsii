#!/usr/bin/env python3
"""Draw selected signals from a VCD file as a clean waveform PNG.

Usage: plot_vcd.py in.vcd out.png sig1 sig2 ...      (top-level signal names)
Needs matplotlib:  pip install matplotlib
"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


UNIT_NS = {"s": 1e9, "ms": 1e6, "us": 1e3, "ns": 1.0, "ps": 1e-3, "fs": 1e-6}


def timescale_ns(path):
    """Length of one VCD time step, in nanoseconds."""
    import re
    with open(path) as f:
        head = f.read(4000)
    m = re.search(r"\$timescale\s+(\d+)\s*(\w+)", head)
    return int(m.group(1)) * UNIT_NS[m.group(2)] if m else 1.0


def parse_vcd(path, wanted):
    ids, widths, scope_depth = {}, {}, 0
    changes = {}
    t = 0
    with open(path) as f:
        in_defs = True
        for line in f:
            line = line.strip()
            if in_defs:
                if line.startswith("$scope"):
                    scope_depth += 1
                elif line.startswith("$upscope"):
                    scope_depth -= 1
                elif line.startswith("$var"):
                    p = line.split()
                    width, ident, name = int(p[2]), p[3], p[4]
                    if scope_depth == 1 and name in wanted and name not in ids.values():
                        ids[ident] = name
                        widths[name] = width
                        changes[name] = []
                elif line.startswith("$enddefinitions"):
                    in_defs = False
                continue
            if not line:
                continue
            if line[0] == "#":
                t = int(line[1:])
            elif line[0] in "01xXzZ" and line[1:] in ids:
                changes[ids[line[1:]]].append((t, line[0]))
            elif line[0] in "bB":
                val, ident = line[1:].split()
                if ident in ids:
                    changes[ids[ident]].append((t, val))
    return changes, widths, t


def main():
    vcd, out, names = sys.argv[1], sys.argv[2], sys.argv[3:]
    changes, widths, tend = parse_vcd(vcd, set(names))
    k = timescale_ns(vcd)
    changes = {n: [(t * k, v) for t, v in ev] for n, ev in changes.items()}
    tend *= k
    fig, axes = plt.subplots(len(names), 1, sharex=True, figsize=(12, 1.0 * len(names) + 0.8))
    if len(names) == 1:
        axes = [axes]
    for ax, name in zip(axes, names):
        ev = changes.get(name, [])
        if widths.get(name, 1) == 1:
            xs, ys, last = [], [], None
            for t, v in ev:
                if last is not None:
                    xs.append(t); ys.append(last)
                xs.append(t); ys.append(1 if v == "1" else 0)
                last = ys[-1]
            xs.append(tend); ys.append(last if last is not None else 0)
            ax.step(xs, ys, where="post", color="#1f77b4", lw=1.4)
            ax.set_ylim(-0.3, 1.3)
            ax.set_yticks([0, 1])
        else:
            segs = list(zip(ev, [t for t, _ in ev[1:]] + [tend]))
            for (t0, v), t1 in segs:
                txt = "xx" if "x" in v.lower() else f"{int(v, 2):02X}"
                ax.plot([t0, t1], [1, 1], color="#2ca02c", lw=1.2)
                ax.plot([t0, t1], [0, 0], color="#2ca02c", lw=1.2)
                ax.plot([t0, t0], [0, 1], color="#2ca02c", lw=1.2)
                ax.text((t0 + t1) / 2, 0.5, txt, ha="center", va="center", fontsize=8)
            ax.set_ylim(-0.3, 1.3)
            ax.set_yticks([])
        ax.set_ylabel(name, rotation=0, ha="right", va="center", fontsize=9)
        for s in ("top", "right"):
            ax.spines[s].set_visible(False)
        ax.grid(axis="x", alpha=0.15)
    axes[-1].set_xlabel("time (ns); scaled test clock: 10 clocks per bit")
    fig.tight_layout()
    fig.savefig(out, dpi=150)
    print("wrote", out)


if __name__ == "__main__":
    main()
