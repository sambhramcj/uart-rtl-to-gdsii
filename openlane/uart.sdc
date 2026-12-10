# UART block constraints. All timing values derive from CLOCK_PERIOD in config.json.
set clk_period $::env(CLOCK_PERIOD)

create_clock -name clk -period $clk_period [get_ports $::env(CLOCK_PORT)]
set_clock_uncertainty 0.25 [get_clocks clk]

# Assume the surrounding logic uses 40% of the period on each side of the block.
set io_delay [expr {$clk_period * 0.4}]
set_input_delay  $io_delay -clock clk [get_ports {tx_start tx_data[*] rx}]
set_output_delay $io_delay -clock clk [get_ports {tx tx_busy tx_done rx_data[*] rx_valid frame_error}]

# Asynchronous reset: recovery/removal checks are not timed (noted in the README).
set_false_path -from [get_ports rst_n]
