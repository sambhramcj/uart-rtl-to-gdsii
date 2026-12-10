create_clock -name clk -period 20.0 [get_ports clk]

set_input_delay 0.0 -clock clk [get_ports {tx_start tx_data[*] rx}]
set_output_delay 0.0 -clock clk [get_ports {tx tx_busy tx_done rx_data[*] rx_valid frame_error}]

set_false_path -from [get_ports rst_n]
