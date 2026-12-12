# UART RTL regression. Run `make help` for targets.
.RECIPEPREFIX = >
SHELL := /bin/bash
PY ?= python3

TESTS := tb_baud_tick_gen tb_uart_tx tb_uart_rx tb_uart_rx_errors \
         tb_uart_rx_frame_error tb_uart tb_uart_bit_timing tb_uart_real_params \
         tb_uart_waveform tb_uart_rx_equiv

.PHONY: help test lint wave flow clean

help:
> @echo "make test   - run every self-checking testbench (Icarus Verilog)"
> @echo "make lint   - Verilator lint on the RTL"
> @echo "make wave   - write docs/images/waveform_loopback.png (needs matplotlib)"
> @echo "make flow   - run the OpenLane RTL-to-GDSII flow"
> @echo "make clean  - remove build outputs"

test:
> @mkdir -p build
> @fail=0; \
> for t in $(TESTS); do \
>   if ! iverilog -g2012 -o build/$$t.vvp rtl/*.v tb/ref/*.v tb/$$t.v; then echo "COMPILE FAIL: $$t"; fail=1; continue; fi; \
>   out=$$(cd build && vvp $$t.vvp 2>&1); \
>   echo "$$out" | grep -E "PASS|FAIL|ERROR"; \
>   if echo "$$out" | grep -qE "FAIL|ERROR|fatal" || ! echo "$$out" | grep -q "PASS"; then echo "==> $$t FAILED"; fail=1; fi; \
> done; \
> if [ $$fail -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi

lint:
> verilator --lint-only -Wall -Irtl rtl/*.v --top-module uart_top

wave:
> @mkdir -p build docs/images
> iverilog -g2012 -o build/tb_uart_waveform.vvp rtl/*.v tb/tb_uart_waveform.v
> cd build && vvp tb_uart_waveform.vvp | grep -E "PASS|FAIL"
> $(PY) scripts/plot_vcd.py build/uart_waveform.vcd docs/images/waveform_loopback.png clk tx_start tx_data tx tx_busy rx_valid rx_data frame_error

flow:
> ./scripts/run_flow.sh

clean:
> rm -rf build
