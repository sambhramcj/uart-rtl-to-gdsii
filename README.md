# UART: RTL to GDSII on SKY130

An 8N1 UART (transmitter, receiver, baud generator) written in Verilog, verified with self-checking testbenches, and taken through the full physical design flow (synthesis, floorplan, placement, CTS, routing, signoff) using OpenLane 1 on the open SKY130 PDK. The clock period, core utilisation and synthesis strategy were then swept (51 flow runs) to find a configuration that closes timing at 222 MHz with a smaller core. Everything needed to reproduce the results is in this repository.

![Final layout](docs/images/layout_full.png)

## Key results

Final configuration (`openlane/config.json`): clock 4.5 ns (222 MHz), `SYNTH_STRATEGY` `DELAY 0`, 50% target core utilisation.

| Metric | Value |
|---|---|
| Worst setup slack (slowest corner) | +0.37 ns |
| Worst hold slack | +0.10 ns |
| Die area | 10,333 um2 |
| Core area / final utilisation | 7,176 um2 / 54.4% |
| Synthesized cells | 298 |
| Power, typical corner (vectorless estimate) | 1140 uW |
| Magic DRC / KLayout DRC / LVS / antenna | 0 / clean / 0 / 0 |

Timing per library corner (worst across the min, nominal and max RC extractions):

| Corner | Setup slack | Hold slack | Power, nominal RC |
|---|---|---|---|
| Fastest | +1.79 ns | +0.10 ns | 1330 uW |
| Typical | +1.42 ns | +0.30 ns | 1140 uW |
| Slowest | +0.37 ns | +0.85 ns | 917 uW |

Compared with OpenLane's default synthesis strategy (`AREA 0`) and 35% utilisation, the tuned configuration closes timing 22% faster in a smaller core:

| | Default (AREA 0, 35%) | Tuned (DELAY 0, 50%) |
|---|---|---|
| Dependable closure | 5.5 ns, 182 MHz (+0.07 ns) | 4.5 ns, 222 MHz (+0.37 ns) |
| Core area | 9,240 um2 | 7,176 um2 (-22%) |
| Die area | 12,881 um2 | 10,333 um2 (-20%) |
| Synthesized cells | 269 | 298 (+11%) |
| Power, typical corner | 1040 uW | 1140 uW (+10%) |

The tuned configuration meets timing at every period tested from 4.8 ns down to 4.1 ns (208 to 244 MHz); 4.0 ns misses by 0.01 ns. Deliverables (GDSII, LEF, DEF, netlist, SDC, reports, checksums): `deliverables/final_4p5ns`.

## Design

- 8 data bits, no parity, 1 stop bit, LSB first. Parameters: `CLOCK_HZ` (default 50 MHz) and `BAUD_RATE` (default 115200), giving 434 clocks per bit.
- `baud_tick_gen`: counter-based baud tick, gated by an enable.
- `uart_tx`: state machine with `tx_start`, `busy` and `done` handshakes. A `tx_start` while busy is ignored.
- `uart_rx`: two-flop input synchronizer, start-bit validation at mid-bit (rejects glitches), mid-bit data sampling, stop-bit check. A bad stop bit raises `frame_error` for one cycle and the receiver then waits for the line to return high before re-arming, so a held-low line (break) cannot cause repeated false starts. The terminal-count compare is registered one cycle early (a `hit` flag), which keeps the wide compare out of the counter reload path. Needs at least 4 clocks per bit.
- Asynchronous active-low reset (`rst_n`).
- `uart_top` ports: `clk`, `rst_n`, `tx_start`, `tx_data[7:0]`, `tx`, `tx_busy`, `tx_done`, `rx`, `rx_data[7:0]`, `rx_valid`, `frame_error`.

## Verification

`make test` runs ten self-checking testbenches with Icarus Verilog (about 30 seconds). `make lint` runs Verilator `-Wall` (no warnings).

| Test | What it checks |
|---|---|
| `tb_baud_tick_gen` | tick spacing |
| `tb_uart_tx`, `tb_uart_bit_timing` | start bit, data bits and stop bit timing on the TX line |
| `tb_uart_rx` | basic reception |
| `tb_uart_rx_errors` | a frame with a bad stop bit is rejected and the receiver recovers |
| `tb_uart_rx_frame_error` | exactly one `frame_error` for a bad stop bit and for a long break, recovery afterwards, glitch rejection, non-symmetric bytes (01, 80, 35) |
| `tb_uart` | exhaustive loopback of all 256 byte values |
| `tb_uart_real_params` | real operating point (50 MHz, 434 clocks per bit): TX bit order with non-symmetric bytes, RX at 0 and +/-4% baud error, `tx_start` ignored while busy |
| `tb_uart_waveform` | loopback of one byte, also used to generate the waveform below |
| `tb_uart_rx_equiv` | random-stimulus equivalence of `uart_rx` against a straightforward reference implementation (`tb/ref/uart_rx_ref.v`): 9 configurations from 4 to 434 clocks per bit, 13,612 valid frames, outputs compared every clock cycle, 0 mismatches |

![Loopback waveform](docs/images/waveform_loopback.png)

The waveform uses a scaled-down clock (10 clocks per bit) so it stays readable. It shows `0x35` sent LSB first, `rx_valid` pulsing, and `rx_data` updating to `0x35`.

## Physical design flow

- Tools: OpenLane 1 (commit `e0d2e618a8834e733d28dfcc02fa166941be7e71`), SKY130A (open_pdks `bdc9412b3e468c102d01b7cf6337be06ec6e9c9a`), `sky130_fd_sc_hd`.
- Configuration (`openlane/config.json`): clock period 4.5 ns, `SYNTH_STRATEGY` `DELAY 0`, 50% target core utilisation, max fanout 8, custom pin order (`openlane/pin_order.cfg`).
- Constraints (`openlane/uart.sdc`): input and output delays of 40% of the clock period, 0.25 ns clock uncertainty, `rst_n` treated as a false path (asynchronous reset, recovery and removal not timed). All values derive from `CLOCK_PERIOD`, so one setting drives the sweeps.

## PPA exploration

`scripts/explore_ppa.py` runs the flow over a grid of configuration knobs, `scripts/collect_results.py` extracts timing, power and area from each run, and `scripts/plot_ppa.py` plots the results and lists the Pareto-optimal configurations. All flow runs are deterministic: re-running a configuration gives identical results. The 51 flow runs below are in `results/`.

### 1. Clock sweep, default configuration (AREA 0, 35% utilisation)

`results/clock_sweep_default_recipe.csv`:

| Period | Setup slack | Typical power | Result |
|---|---|---|---|
| 5.7 ns | +0.27 ns | 1000 uW | pass |
| 5.6 ns | +0.17 ns | 1020 uW | pass |
| 5.5 ns | +0.07 ns | 1040 uW | pass |
| 5.4 ns | -0.03 ns | 1060 uW | fail |
| 5.3 ns | +0.06 ns | 1080 uW | pass |
| 5.2 ns | -0.04 ns | 1110 uW | fail |
| 5.1 ns | -0.10 ns | 1130 uW | fail |
| 5.0 ns | +0.03 ns | 1150 uW | pass |
| 4.9 ns | -0.05 ns | 1170 uW | fail |
| 4.8 ns | -0.04 ns | 1220 uW | fail |
| 4.6 ns | -0.20 ns | 1260 uW | fail |
| 4.4 ns | -0.21 ns | 1340 uW | fail |

Timing closes continuously from 5.7 down to 5.5 ns; the passes at 5.3 and 5.0 ns are isolated (neighbours fail), so they are best-case runs, not stable operating points. At 5.4 ns the worst path starts at the receiver state register (`uart_receiver.state[0]`) and runs through state-decode gates and the counter reload mux. Hold slack stays at about +0.10 ns at every period because OpenLane's hold repair targets a 0.1 ns margin (`PL_RESIZER_HOLD_SLACK_MARGIN`).

### 2. Core utilisation (default synthesis strategy)

`results/ppa_util.csv`. Placed cell area is nearly constant (3,710 to 3,815 um2) and power varies by about 2% between utilisations at each clock, so the logic itself does not change; only the core shrinks.

| Target utilisation | Core area | Die area | Slack at 6.0 ns | Slack at 5.5 ns | Slack at 5.0 ns |
|---|---|---|---|---|---|
| 30% | 10,840 um2 | 14,712 um2 | +0.43 ns | +0.07 ns | -0.02 ns (fail) |
| 40% | 8,134 um2 | 11,493 um2 | +0.19 ns | +0.01 ns | -0.07 ns (fail) |
| 50% | 6,386 um2 | 9,524 um2 | +0.16 ns | +0.10 ns | +0.01 ns |
| 60% | 5,439 um2 | 8,190 um2 | +0.16 ns | +0.01 ns | -0.02 ns (fail) |

Going from 30% to 60% halves the core area with no measurable timing cost at 6.0 and 5.5 ns. 50% was chosen because it passes at all three clocks and 60% has almost no margin at 5.5 ns. This holds for this small block; larger designs run into routing congestion at high utilisation.

![Core area vs frequency by utilisation](docs/images/ppa_util_freq_area.png)

### 3. Synthesis strategy (35% utilisation)

`results/ppa_synth.csv`. All ten runs closed timing.

| Strategy | Cells | Slack at 5.5 ns | Slack at 5.0 ns | Power at 5.5 ns | Power at 5.0 ns |
|---|---|---|---|---|---|
| AREA 0 (default) | 269 | +0.07 ns | +0.03 ns | 1040 uW | 1150 uW |
| AREA 2 | 266 | +0.44 ns | +0.09 ns | 1030 uW | 1130 uW |
| DELAY 0 | 298 | +0.24 ns | +0.64 ns | 943 uW | 1040 uW |
| DELAY 1 | 305 | +0.73 ns | +0.43 ns | 1090 uW | 1200 uW |
| DELAY 2 | 297 | +0.70 ns | +0.40 ns | 1080 uW | 1180 uW |

The default `AREA 0` was the weakest strategy for timing. The DELAY strategies buy 0.4 to 0.6 ns of slack at 5.0 ns for about 10% more cells.

### 4. Clock sweep, 50% utilisation, three strategies

`results/ppa_fast.csv` and `results/ppa_fine.csv` (setup slack; negative means timing missed):

| Period | Frequency | AREA 2 | DELAY 0 | DELAY 1 | DELAY 0 typical power |
|---|---|---|---|---|---|
| 4.8 ns | 208 MHz | +0.03 | +0.10 | +0.29 | 1070 uW |
| 4.7 ns | 213 MHz | - | +0.16 | - | 1090 uW |
| 4.6 ns | 217 MHz | - | +0.46 | - | 1110 uW |
| 4.5 ns | 222 MHz | -0.14 | **+0.37** | +0.11 | 1140 uW |
| 4.4 ns | 227 MHz | - | +0.30 | - | 1180 uW |
| 4.3 ns | 233 MHz | - | +0.24 | - | 1190 uW |
| 4.2 ns | 238 MHz | -0.23 | +0.14 | -0.07 | 1220 uW |
| 4.1 ns | 244 MHz | - | +0.02 | - | 1260 uW |
| 4.0 ns | 250 MHz | -0.33 | -0.01 | -0.20 | 1280 uW |

`DELAY 0` meets timing at every period from 4.8 to 4.1 ns and misses 4.0 ns by 0.01 ns, so 4.5 ns (+0.37 ns) was chosen as the operating point with margin. `AREA 2` gives the smallest core (6,386 um2) but stops closing at 4.5 ns; `DELAY 1` ranks differently depending on the period, so the strategies do not order consistently and a grid is worth running.

![Core area vs frequency by synthesis strategy](docs/images/ppa_fast_freq_area.png)

![Power vs frequency by synthesis strategy](docs/images/ppa_fast_freq_power.png)

![Metal layers and power straps](docs/images/layout_routing.png)

![Layout opened in KLayout](docs/images/layout_klayout.png)

## Notes and limitations

- **Power numbers are vectorless estimates** (default switching activity), not derived from simulation. Use them to compare runs, not as a power spec.
- **The tuned configuration was found on this block only.** Other designs may prefer different strategies and utilisation.
- **Results near the frequency limit are sensitive to the exact clock period** (a few hundredths of a nanosecond), though the flow itself is deterministic.
- **IR drop** analysis is not meaningful for this block: the power grid was scaled down for the small core and no supply locations were given (OpenLane warns about both). It is not used as a signoff result.
- **No gate-level simulation** of the post-layout netlist has been run yet.
- **Reset is not synchronized.** `rst_n` asserts and releases asynchronously and is excluded from timing; a top-level integration would add a reset synchronizer.
- **I/O timing is an assumption** (40% of the period on each side), not tied to a specific board or neighbouring block.
- **Fixed 8N1 format.** No parity, configurable length or oversampling. The receiver samples once per bit at mid-bit and tolerates about +/-4% baud error in simulation.
- OpenLane's lint step reports 437 `TIMESCALEMOD` warnings. They come from the PDK cell models having no `timescale` while the RTL does; Verilator `-Wall` on the RTL alone is clean.

## What I would do differently

- One-hot encode the receiver state machine to shorten the state-decode path, then re-sweep.
- Explore more knobs (placement density, CTS settings, `SYNTH_SIZING`) and run a finer clock grid.
- Annotate switching activity from simulation (VCD or SAIF) for realistic power numbers.
- Run gate-level simulation of the final netlist against the RTL testbenches.
- Repeat the flow with a commercial toolchain and compare area, timing and power against these open-source results.

## Reproducing the results

~~~
make test                          # all testbenches, including the equivalence check
make lint                          # Verilator lint
PY=python3 make wave               # regenerate the waveform (needs matplotlib)
make flow                          # OpenLane flow with the final configuration (needs OpenLane 1 + Docker)
python3 scripts/explore_ppa.py --grid CLOCK_PERIOD=4.8,4.5 "SYNTH_STRATEGY=DELAY 0,AREA 2" FP_CORE_UTIL=50 --out results/example.csv
python3 scripts/plot_ppa.py docs/images/example results/example.csv --area core_area_um2
python3 scripts/collect_results.py <run_dir>                # summarise a run
python3 scripts/render_layout.py <file.gds> out.png         # render a layout (needs the klayout Python package)
~~~

`scripts/run_flow.sh` expects OpenLane 1 at `~/asic-projects/openlane1-flow` (override with `OPENLANE_ROOT`). To reproduce the default-configuration results, set `SYNTH_STRATEGY` to `AREA 0` and `FP_CORE_UTIL` to 35 (the explore script overrides any key in `config.json`, including the one inside the PDK block).

## Repository layout

~~~
rtl/          Verilog sources
tb/           self-checking testbenches; tb/ref holds the reference receiver used by the equivalence test
openlane/     config.json, pin_order.cfg, uart.sdc, tool and PDK versions
scripts/      flow runner, PPA exploration, clock sweep, results collector, plots and renderers
deliverables/ final_4p5ns: GDSII, LEF, DEF, netlist, SDC and reports
results/      sweep CSVs: default-configuration clock sweep, utilisation, synthesis strategy, tuned clock sweeps
docs/images/  layout, waveform and PPA figures
Makefile      test, lint, wave and flow targets
~~~
