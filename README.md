# UART: RTL to GDSII on SKY130

An 8N1 UART (transmitter, receiver, baud generator) written in Verilog, verified with self-checking testbenches, and taken through the full physical design flow (synthesis, floorplan, placement, CTS, routing, signoff) using OpenLane 1 on the open SKY130 PDK. The block closes timing at 175 MHz with clean DRC, LVS and antenna checks, and this repository contains everything needed to reproduce the results.

![Final layout](docs/images/layout_full.png)

## Key results

| | 20 ns baseline | 5.7 ns (max frequency) |
|---|---|---|
| Clock | 50 MHz | 175 MHz |
| Worst setup slack (slowest corner) | +9.07 ns | +0.09 ns |
| Worst hold slack | about +0.10 ns | about +0.10 ns |
| Die area | 13,131 um2 (109 x 120 um) | 13,131 um2 |
| Core utilisation | 39.3% | 39.5% |
| Synthesized cells | 286 | 286 |
| Power, typical corner (vectorless estimate) | 278 uW | 975 uW |
| Magic DRC / KLayout DRC / LVS / antenna | 0 / clean / 0 / 0 | 0 / clean / 0 / 0 |

Setup slack at every library corner (worst across the min, nominal and max RC extractions):

| Corner | 20 ns | 5.7 ns |
|---|---|---|
| Fastest | +10.95 ns | +2.36 ns |
| Typical | +10.45 ns | +1.85 ns |
| Slowest | +9.07 ns | +0.09 ns |

Deliverables for both runs (GDSII, LEF, DEF, netlist, SDC, reports, checksums) are in `deliverables/baseline_20ns` and `deliverables/fmax_5p7ns`.

## Design

- 8 data bits, no parity, 1 stop bit, LSB first. Parameters: `CLOCK_HZ` (default 50 MHz) and `BAUD_RATE` (default 115200), giving 434 clocks per bit.
- `baud_tick_gen`: counter-based baud tick, gated by an enable.
- `uart_tx`: state machine with `tx_start`, `busy` and `done` handshakes. A `tx_start` while busy is ignored.
- `uart_rx`: two-flop input synchronizer, start-bit validation at mid-bit (rejects glitches), mid-bit data sampling, stop-bit check. A bad stop bit raises `frame_error` for one cycle and the receiver then waits for the line to return high before re-arming, so a held-low line (break) cannot cause repeated false starts.
- Asynchronous active-low reset (`rst_n`).
- `uart_top` ports: `clk`, `rst_n`, `tx_start`, `tx_data[7:0]`, `tx`, `tx_busy`, `tx_done`, `rx`, `rx_data[7:0]`, `rx_valid`, `frame_error`.

## Verification

`make test` runs nine self-checking testbenches with Icarus Verilog. `make lint` runs Verilator `-Wall` (no warnings).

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

![Loopback waveform](docs/images/waveform_loopback.png)

The waveform uses a scaled-down clock (10 clocks per bit) so it stays readable. It shows `0x35` sent LSB first, `rx_valid` pulsing, and `rx_data` updating to `0x35`.

## Physical design flow

- Tools: OpenLane 1 (commit `e0d2e618a8834e733d28dfcc02fa166941be7e71`), SKY130A (open_pdks `bdc9412b3e468c102d01b7cf6337be06ec6e9c9a`), `sky130_fd_sc_hd`.
- Configuration (`openlane/config.json`): 35% target core utilisation, max fanout 8, custom pin order (`openlane/pin_order.cfg`).
- Constraints (`openlane/uart.sdc`): input and output delays of 40% of the clock period, 0.25 ns clock uncertainty, `rst_n` treated as a false path (asynchronous reset, recovery and removal not timed). All values derive from `CLOCK_PERIOD`, so one setting drives the clock sweep.

### Clock sweep

`scripts/sweep_clock.py` re-runs the flow at each period and records the results in `results/clock_sweep.csv` and `results/clock_sweep_fine.csv`.

| Period | Frequency | Worst setup slack | Typical power | Result |
|---|---|---|---|---|
| 20 ns | 50 MHz | +9.07 ns | 278 uW | pass |
| 12 ns | 83 MHz | +4.28 ns | 464 uW | pass |
| 8 ns | 125 MHz | +1.82 ns | 695 uW | pass |
| 6 ns | 167 MHz | +0.21 ns | 928 uW | pass |
| 5.9 ns | 169 MHz | +0.29 ns | 942 uW | pass |
| 5.8 ns | 172 MHz | +0.19 ns | 958 uW | pass |
| **5.7 ns** | **175 MHz** | **+0.09 ns** | **975 uW** | **pass** |
| 5.6 ns | 179 MHz | -0.01 ns | 993 uW | fail |
| 5.5 ns | 182 MHz | -0.10 ns | 1010 uW | fail |
| 5.0 ns | 200 MHz | -0.08 ns | 1110 uW | fail |

Observations:

- **Maximum frequency is 175 MHz** with all corners meeting setup and hold. The failures at 5.5 and 5.0 ns are not strictly monotonic, which is normal heuristic variation in placement and timing repair.
- **Critical path:** at 5.5 ns the worst path starts at the receiver baud counter (`uart_receiver.counter[0]`), passes through two OR4 gates and a mux, and ends at another receiver register. The terminal-count compare in the receiver limits the clock. A natural optimisation is to register that compare one cycle early.
- **Hold:** worst hold slack stays at about +0.10 ns at every period because OpenLane's hold repair targets a 0.1 ns margin (`PL_RESIZER_HOLD_SLACK_MARGIN`). At 5.7 ns, CTS found 18 endpoints with hold violations and the resizer inserted 20 hold buffers.
- **Synthesis does not change with the clock:** the synthesized cell count is 286 at every period, because the flow uses an area-oriented synthesis strategy. Only placement and timing repair respond to tighter clocks.
- **Power** scales almost linearly with frequency (about 5.6 uW per MHz). Clock and sequential cells account for roughly 95% of it.

![Metal layers and power straps](docs/images/layout_routing.png)

![Layout opened in KLayout](docs/images/layout_klayout.png)

## Notes and limitations

- **Power numbers are vectorless estimates** (default switching activity), not derived from simulation. Absolute values overstate a real UART running at its baud rate; use them for comparing runs, not as a power spec.
- **IR drop** analysis is not meaningful for this block: the power grid was scaled down for the small core and no supply locations were given (OpenLane warns about both). It is not used as a signoff result.
- **No gate-level simulation** of the post-layout netlist has been run yet.
- **Reset is not synchronized.** `rst_n` asserts and releases asynchronously and is excluded from timing; a top-level integration would add a reset synchronizer.
- **I/O timing is an assumption** (40% of the period on each side), not tied to a specific board or neighbouring block.
- **Fixed 8N1 format.** No parity, configurable length or oversampling. The receiver samples once per bit at mid-bit and tolerates about +/-4% baud error in simulation.
- OpenLane's lint step reports 437 `TIMESCALEMOD` warnings. They come from the PDK cell models having no `timescale` while the RTL does; Verilator `-Wall` on the RTL alone is clean.

## What I would do differently

- Register the receiver's terminal-count compare to remove the critical path, then re-sweep the clock.
- Sweep the synthesis strategy and utilisation as well as the clock to map the full power, performance and area trade-off.
- Annotate switching activity from simulation (VCD or SAIF) for realistic power numbers.
- Run gate-level simulation of the final netlist against the RTL testbenches.
- Repeat the flow with a commercial toolchain and compare area, timing and power against these open-source results.

## Reproducing the results

~~~
make test                          # all testbenches
make lint                          # Verilator lint
PY=python3 make wave               # regenerate the waveform (needs matplotlib)
make flow                          # OpenLane flow (needs OpenLane 1 + Docker; see scripts/run_flow.sh)
python3 scripts/sweep_clock.py     # clock sweep, writes results/clock_sweep.csv
python3 scripts/collect_results.py <run_dir>                    # summarise a run
python3 scripts/render_layout.py <file.gds> out.png             # render a layout (needs the klayout Python package)
~~~

`scripts/run_flow.sh` expects OpenLane 1 at `~/asic-projects/openlane1-flow` (override with `OPENLANE_ROOT`).

## Repository layout

~~~
rtl/          Verilog sources
tb/           self-checking testbenches
openlane/     config.json, pin_order.cfg, uart.sdc, tool and PDK versions
scripts/      flow runner, clock sweep, results collector, layout and waveform renderers
deliverables/ GDSII, LEF, DEF, netlist, SDC and reports for the baseline and max-frequency runs
results/      clock sweep CSVs
docs/images/  layout and waveform figures
Makefile      test, lint, wave and flow targets
~~~
