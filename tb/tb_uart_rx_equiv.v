`timescale 1ns/1ps

// Random-stimulus equivalence check: the optimised uart_rx must match the
// reference receiver (uart_rx_ref) on every output, every clock cycle.
// Stimulus mixes valid frames, bad stop bits, glitches, breaks and idle gaps.
module equiv_case #(
    parameter integer CLOCK_HZ  = 100,
    parameter integer BAUD_RATE = 10,
    parameter integer FRAMES    = 2000,
    parameter integer SEED      = 1,
    parameter integer JITTER    = 0
) (
    output reg done,
    output reg [31:0] mismatches,
    output reg [31:0] valids
);
    localparam integer CPB = (CLOCK_HZ + BAUD_RATE / 2) / BAUD_RATE;

    reg clk = 1'b0, rst_n = 1'b0, rx = 1'b1;
    always #5 clk = ~clk;

    wire [7:0] d_a, d_b;
    wire v_a, v_b, e_a, e_b;

    uart_rx     #(.CLOCK_HZ(CLOCK_HZ), .BAUD_RATE(BAUD_RATE)) dut (
        .clk(clk), .rst_n(rst_n), .rx(rx), .rx_data(d_a), .rx_valid(v_a), .frame_error(e_a));
    uart_rx_ref #(.CLOCK_HZ(CLOCK_HZ), .BAUD_RATE(BAUD_RATE)) ref_ (
        .clk(clk), .rst_n(rst_n), .rx(rx), .rx_data(d_b), .rx_valid(v_b), .frame_error(e_b));

    integer seed;
    initial begin mismatches = 0; valids = 0; done = 0; end

    always @(posedge clk) begin
        if (rst_n) begin
            if (d_a !== d_b || v_a !== v_b || e_a !== e_b) begin
                mismatches = mismatches + 1;
                if (mismatches <= 3)
                    $display("MISMATCH CPB=%0d t=%0t dut(%02h,%b,%b) ref(%02h,%b,%b)",
                             CPB, $time, d_a, v_a, e_a, d_b, v_b, e_b);
            end
            if (v_b) valids = valids + 1;
        end
    end

    function integer rnd(input integer n);   // 0..n-1
        integer r;
        begin
            r = $random(seed);
            if (r < 0) r = -r;
            if (r < 0) r = 0;
            rnd = r % n;
        end
    endfunction

    task hold(input b, input integer clocks);
        begin rx = b; repeat (clocks) @(negedge clk); end
    endtask

    function integer bitlen(input integer dummy);
        begin
            bitlen = CPB;
            if (JITTER != 0) bitlen = CPB + rnd(3) - 1;   // +/-1 clock
        end
    endfunction

    integer f, k, kind, gap;
    reg [7:0] data;
    initial begin
        seed = SEED;
        repeat (4) @(negedge clk); rst_n = 1'b1; repeat (3) @(negedge clk);
        for (f = 0; f < FRAMES; f = f + 1) begin
            kind = rnd(100);
            data = rnd(256);
            if (kind < 70) begin                       // good frame
                hold(0, bitlen(0));
                for (k = 0; k < 8; k = k + 1) hold(data[k], bitlen(0));
                hold(1, bitlen(0));
            end else if (kind < 82) begin              // bad stop bit
                hold(0, bitlen(0));
                for (k = 0; k < 8; k = k + 1) hold(data[k], bitlen(0));
                hold(0, bitlen(0));
            end else if (kind < 92) begin              // glitch of random width
                hold(0, 1 + rnd(CPB));
            end else begin                             // break (line held low)
                hold(0, CPB * (8 + rnd(8)));
            end
            gap = rnd(4);                              // idle gap 0..3 bits plus a few clocks
            hold(1, gap * CPB + rnd(CPB));
        end
        hold(1, CPB * 20);
        done = 1;
    end
endmodule

module tb_uart_rx_equiv;
    wire [8:0] done;
    wire [31:0] m0, m1, m2, m3, m4, m5, m6, m7, m8;
    wire [31:0] v0, v1, v2, v3, v4, v5, v6, v7, v8;

    equiv_case #(.CLOCK_HZ(100),   .BAUD_RATE(10), .FRAMES(3000), .SEED(11))               c0 (done[0], m0, v0);  // 10 clk/bit
    equiv_case #(.CLOCK_HZ(40),    .BAUD_RATE(10), .FRAMES(3000), .SEED(12))               c1 (done[1], m1, v1);  // 4 clk/bit (minimum)
    equiv_case #(.CLOCK_HZ(50),    .BAUD_RATE(10), .FRAMES(3000), .SEED(13))               c2 (done[2], m2, v2);  // 5 clk/bit
    equiv_case #(.CLOCK_HZ(70),    .BAUD_RATE(10), .FRAMES(3000), .SEED(14))               c3 (done[3], m3, v3);  // 7 clk/bit
    equiv_case #(.CLOCK_HZ(160),   .BAUD_RATE(10), .FRAMES(3000), .SEED(15))               c4 (done[4], m4, v4);  // 16 clk/bit
    equiv_case #(.CLOCK_HZ(330),   .BAUD_RATE(10), .FRAMES(1500), .SEED(16), .JITTER(1))   c5 (done[5], m5, v5);  // 33 clk/bit, jitter
    equiv_case #(.CLOCK_HZ(1000),  .BAUD_RATE(10), .FRAMES(600),  .SEED(17), .JITTER(1))   c6 (done[6], m6, v6);  // 100 clk/bit, jitter
    equiv_case #(.CLOCK_HZ(50000000), .BAUD_RATE(115200), .FRAMES(150), .SEED(18), .JITTER(1)) c7 (done[7], m7, v7); // real 434 clk/bit
    equiv_case #(.CLOCK_HZ(110),   .BAUD_RATE(10), .FRAMES(3000), .SEED(19))               c8 (done[8], m8, v8);  // 11 clk/bit (odd)

    initial begin
        wait (&done);
        #100;
        if ((m0 | m1 | m2 | m3 | m4 | m5 | m6 | m7 | m8) !== 0)
            $fatal(1, "FAIL equivalence: mismatches %0d %0d %0d %0d %0d %0d %0d %0d %0d",
                   m0, m1, m2, m3, m4, m5, m6, m7, m8);
        $display("PASS: optimised RX equals reference on 9 configurations (%0d valid frames compared)",
                 v0 + v1 + v2 + v3 + v4 + v5 + v6 + v7 + v8);
        $finish;
    end

    initial begin #2000000000; $fatal(1, "FAIL equivalence: watchdog"); end
endmodule
