`timescale 1ns/1ps

module tb_uart_rx_frame_error;
    reg clk = 1'b0, rst_n = 1'b0, rx = 1'b1;
    always #5 clk = ~clk;

    wire [7:0] d;
    wire v, fe;

    uart_rx #(.CLOCK_HZ(100), .BAUD_RATE(10)) dut (
        .clk(clk), .rst_n(rst_n), .rx(rx),
        .rx_data(d), .rx_valid(v), .frame_error(fe)
    );

    integer nv = 0, nfe = 0, errs = 0;
    reg [7:0] last;

    always @(posedge clk) begin
        if (v)  begin nv  = nv + 1; last = d; end
        if (fe) nfe = nfe + 1;
    end

    task send_bit(input b);
        begin rx = b; repeat (10) @(negedge clk); end
    endtask

    task send_frame(input [7:0] x, input stop);
        integer k;
        begin
            send_bit(1'b0);
            for (k = 0; k < 8; k = k + 1) send_bit(x[k]);
            send_bit(stop);
        end
    endtask

    initial begin
        repeat (3) @(negedge clk); rst_n = 1'b1; repeat (3) @(negedge clk);

        // Non-symmetric bytes: would expose a bit-order mistake
        send_frame(8'h01, 1'b1); send_frame(8'h80, 1'b1); send_frame(8'h35, 1'b1);
        repeat (5) @(negedge clk);
        if (nv != 3 || nfe != 0 || last !== 8'h35) begin
            errs = errs + 1; $display("FAIL good frames");
        end else $display("PASS 01, 80, 35 received, no frame_error");

        // Bad stop bit
        nv = 0; nfe = 0; send_frame(8'hC1, 1'b0); rx = 1'b1; repeat (20) @(negedge clk);
        if (nv != 0 || nfe != 1) begin
            errs = errs + 1; $display("FAIL bad stop bit nv=%0d nfe=%0d", nv, nfe);
        end else $display("PASS bad stop bit gives exactly 1 frame_error, no valid");

        // Break: line held low for 300 clocks
        nv = 0; nfe = 0; rx = 1'b0; repeat (300) @(negedge clk); rx = 1'b1; repeat (20) @(negedge clk);
        if (nv != 0 || nfe != 1) begin
            errs = errs + 1; $display("FAIL break nv=%0d nfe=%0d", nv, nfe);
        end else $display("PASS long break gives exactly 1 frame_error");

        // Recovery after break
        nv = 0; nfe = 0; send_frame(8'h6B, 1'b1); repeat (5) @(negedge clk);
        if (nv != 1 || last !== 8'h6B || nfe != 0) begin
            errs = errs + 1; $display("FAIL recovery after break");
        end else $display("PASS receiver recovered after break");

        // Short glitch on the line must be ignored
        nv = 0; nfe = 0; rx = 1'b0; repeat (2) @(negedge clk); rx = 1'b1; repeat (40) @(negedge clk);
        if (nv != 0 || nfe != 0) begin
            errs = errs + 1; $display("FAIL glitch not ignored");
        end else $display("PASS short glitch ignored");

        if (errs != 0) $fatal(1, "tb_uart_rx_frame_error: %0d check(s) failed", errs);
        $display("PASS: all frame_error tests");
        $finish;
    end
endmodule
