`timescale 1ns/1ps

// Sends one byte through uart_top (TX looped back into RX) and dumps a small
// VCD for documentation. Scaled clock: 10 clocks per bit. Also self-checking.
module tb_uart_waveform;
    reg clk = 1'b0, rst_n = 1'b0;
    reg tx_start = 1'b0;
    reg [7:0] tx_data = 8'h00;
    wire tx, tx_busy, tx_done, rx_valid, frame_error;
    wire [7:0] rx_data;

    always #5 clk = ~clk;

    uart_top #(.CLOCK_HZ(100), .BAUD_RATE(10)) dut (
        .clk(clk), .rst_n(rst_n),
        .tx_start(tx_start), .tx_data(tx_data), .tx(tx), .tx_busy(tx_busy), .tx_done(tx_done),
        .rx(tx), .rx_data(rx_data), .rx_valid(rx_valid), .frame_error(frame_error)
    );

    initial begin
        $dumpfile("uart_waveform.vcd");
        $dumpvars(0, tb_uart_waveform);
        repeat (4) @(negedge clk); rst_n = 1'b1; repeat (4) @(negedge clk);
        tx_data = 8'h35; tx_start = 1'b1; @(negedge clk); tx_start = 1'b0;
        wait (rx_valid);
        @(negedge clk);
        if (rx_data !== 8'h35 || frame_error) $fatal(1, "FAIL waveform tb: got %02h", rx_data);
        $display("PASS: waveform testbench received %02h", rx_data);
        repeat (20) @(negedge clk);
        $finish;
    end

    initial begin #100000; $fatal(1, "FAIL waveform tb: timeout"); end
endmodule
