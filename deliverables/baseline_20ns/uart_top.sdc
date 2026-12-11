###############################################################################
# Created by write_sdc
# Thu Dec 10 13:11:46 2026
###############################################################################
current_design uart_top
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name clk -period 20.0000 [get_ports {clk}]
set_clock_uncertainty 0.2500 clk
set_propagated_clock [get_clocks {clk}]
set_input_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rx}]
set_input_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {tx_data[0]}]
set_input_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {tx_data[1]}]
set_input_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {tx_data[2]}]
set_input_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {tx_data[3]}]
set_input_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {tx_data[4]}]
set_input_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {tx_data[5]}]
set_input_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {tx_data[6]}]
set_input_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {tx_data[7]}]
set_input_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {tx_start}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {frame_error}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rx_data[0]}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rx_data[1]}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rx_data[2]}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rx_data[3]}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rx_data[4]}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rx_data[5]}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rx_data[6]}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rx_data[7]}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rx_valid}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {tx}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {tx_busy}]
set_output_delay 8.0000 -clock [get_clocks {clk}] -add_delay [get_ports {tx_done}]
set_false_path\
    -from [get_ports {rst_n}]
###############################################################################
# Environment
###############################################################################
###############################################################################
# Design Rules
###############################################################################
