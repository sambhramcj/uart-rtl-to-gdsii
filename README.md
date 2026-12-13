# UART: RTL to GDSII on SKY130

An 8N1 UART (transmitter, receiver, baud generator) written in Verilog, verified with self-checking testbenches, and taken through the full physical design flow (synthesis, floorplan, placement, CTS, routing, signoff) using OpenLane 1 on the open SKY130 PDK. The clock period was swept to find where timing closes. Everything needed to reproduce the results is in this repository.

![Final layout](docs/images/layout_full.png)

## Key results

At a 5.5 ns clock (182 MHz):

| Metric | Value |
|---|---|
| Worst setup slack (slowest corner) | +0.07 ns |
| Worst hold slack | about +0.10 ns |
| Die area | 12,881 um2 |
| Core area / utilisation | 9,240 um2 / 41.1% |
| Synthesized cells | 269 |
| Power, typical corner (vectorless estimate) | 1040 uW |
| Magic DRC / KLayout DRC / LVS / antenna | 0 / clean / 0 / 0 |

Timing per library corner (worst across the min, nominal and max RC extractions):

| Corner | Setup slack | Hold slack | Power, nominal RC |
|---|---|---|---|
| Fastest | +2.28 ns | +0.10 ns | 1210 uW |
| Typical | +1.73 ns | +0.30 ns | 1040 uW |
| Slowest | +0.07 ns | +0.84 ns | 836 uW |

Deliverables (GDSII, LEF, DEF, netlist, SDC, reports, checksums): `deliverables/final_5p5ns`.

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
- Configuration (`openlane/config.json`): 35% target core utilisation, max fanout 8, custom pin order (`openlane/pin_order.cfg`).
- Constraints (`openlane/uart.sdc`): input and output delays of 40% of the clock period, 0.25 ns clock uncertainty, `rst_n` treated as a false path (asynchronous reset, recovery and removal not timed). All values derive from `CLOCK_PERIOD`, so one setting drives the clock sweep.

### Clock sweep

`scripts/sweep_clock.py` re-runs the flow at each clock period and `scripts/collect_results.py` extracts timing, power and area. Results are in `results/clock_sweep.csv` (setup slack at the worst corner):

| Period | Frequency | Setup slack | Typical power | Result |
|---|---|---|---|---|
| 5.7 ns | 175 MHz | +0.27 ns | 1000 uW | pass |
| 5.6 ns | 179 MHz | +0.17 ns | 1020 uW | pass |
| 5.5 ns | 182 MHz | +0.07 ns | 1040 uW | pass |
| 5.4 ns | 185 MHz | -0.03 ns | 1060 uW | fail |
| 5.3 ns | 189 MHz | +0.06 ns | 1080 uW | pass |
| 5.2 ns | 192 MHz | -0.04 ns | 1110 uW | fail |
| 5.1 ns | 196 MHz | -0.10 ns | 1130 uW | fail |
| 5.0 ns | 200 MHz | +0.03 ns | 1150 uW | pass |
| 4.9 ns | 204 MHz | -0.05 ns | 1170 uW | fail |
| 4.8 ns | 208 MHz | -0.04 ns | 1220 uW | fail |
| 4.6 ns | 217 MHz | -0.20 ns | 1260 uW | fail |
| 4.4 ns | 227 MHz | -0.21 ns | 1340 uW | fail |

Periods slower than 5.7 ns were not swept for this design. Observations:

- **Dependable range:** timing closes at every period from 5.7 ns down to 5.5 ns (182 MHz). Below that it is intermittent.
- **Isolated passes:** 5.3 ns and 5.0 ns (200 MHz) pass, but their neighbours fail, so these are best-case runs, not stable operating points. Near the limit, small changes in the period change the placement and timing-repair result by about 0.1 ns. The flow is deterministic: re-running the same period gives identical results.
- **Critical path:** at 5.4 ns, the worst path (nominal-RC report) starts at the receiver state register (`uart_receiver.state[0]`), runs through state-decode gates and the counter reload mux, and ends at another receiver register. One-hot state encoding is the obvious next step.
- **Hold:** worst hold slack stays at about +0.10 ns at every period, because OpenLane's hold repair targets a 0.1 ns margin (`PL_RESIZER_HOLD_SLACK_MARGIN`).
- **Area:** the synthesized cell count is 269 at every period, because the flow uses an area-oriented synthesis strategy; only placement and timing repair respond to tighter clocks.
- **Power** grows roughly linearly with frequency, at about 6 uW per MHz over this range.

![Metal layers and power straps](docs/images/layout_routing.png)

![Layout opened in KLayout](docs/images/layout_klayout.png)

## Notes and limitations

- **Power numbers are vectorless estimates** (default switching activity), not derived from simulation. Use them to compare runs, not as a power spec.
- **IR drop** analysis is not meaningful for this block: the power grid was scaled down for the small core and no supply locations were given (OpenLane warns about both). It is not used as a signoff result.
- **No gate-level simulation** of the post-layout netlist has been run yet.
- **Reset is not synchronized.** `rst_n` asserts and releases asynchronously and is excluded from timing; a top-level integration would add a reset synchronizer.
- **I/O timing is an assumption** (40% of the period on each side), not tied to a specific board or neighbouring block.
- **Fixed 8N1 format.** No parity, configurable length or oversampling. The receiver samples once per bit at mid-bit and tolerates about +/-4% baud error in simulation.
- **Frequency claims** are for this flow, this PDK and these constraints. Results at the limit are sensitive to the exact clock period, as described above.
- OpenLane's lint step reports 437 `TIMESCALEMOD` warnings. They come from the PDK cell models having no `timescale` while the RTL does; Verilator `-Wall` on the RTL alone is clean.

## What I would do differently

- One-hot encode the receiver state machine to shorten the state-decode path, then re-sweep.
- Sweep the synthesis strategy and utilisation as well as the clock to map the full power, performance and area trade-off.
- Annotate switching activity from simulation (VCD or SAIF) for realistic power numbers.
- Run gate-level simulation of the final netlist against the RTL testbenches.
- Repeat the flow with a commercial toolchain and compare area, timing and power against these open-source results.

## Reproducing the results

~~~
make test                          # all testbenches, including the equivalence check
make lint                          # Verilator lint
PY=python3 make wave               # regenerate the waveform (needs matplotlib)
make flow                          # OpenLane flow (needs OpenLane 1 + Docker; see scripts/run_flow.sh)
python3 scripts/sweep_clock.py     # clock sweep (writes results/clock_sweep.csv)
python3 scripts/merge_sweeps.py OUT.csv IN1.csv IN2.csv     # combine sweeps
python3 scripts/collect_results.py <run_dir>                # summarise a run
python3 scripts/render_layout.py <file.gds> out.png         # render a layout (needs the klayout Python package)
~~~

`scripts/run_flow.sh` expects OpenLane 1 at `~/asic-projects/openlane1-flow` (override with `OPENLANE_ROOT`).

## Repository layout

~~~
rtl/          Verilog sources
tb/           self-checking testbenches; tb/ref holds the reference receiver used by the equivalence test
openlane/     config.json, pin_order.cfg, uart.sdc, tool and PDK versions
scripts/      flow runner, clock sweep, sweep merger, results collector, layout and waveform renderers
deliverables/ final_5p5ns: GDSII, LEF, DEF, netlist, SDC and reports
results/      clock sweep CSV
docs/images/  layout and waveform figures
Makefile      test, lint, wave and flow targets
~~~
