`timescale 1ns/1ps

// Runs the design at its real operating point (50 MHz clock, 115200 baud,
// 434 clocks per bit), unlike the other tests which use a scaled-down clock.
module tb_uart_real_params;
    localparam integer CLK_NS = 20;
    localparam integer CPB    = 434;

    reg clk = 1'b0, rst_n = 1'b0, rx = 1'b1;
    always #(CLK_NS/2) clk = ~clk;

    wire [7:0] rx_data;
    wire       rx_valid, frame_error;

    reg        tx_start = 1'b0;
    reg  [7:0] tx_data  = 8'h00;
    wire       tx, tx_busy, tx_done;

    uart_rx rcv (.clk(clk), .rst_n(rst_n), .rx(rx),
                 .rx_data(rx_data), .rx_valid(rx_valid), .frame_error(frame_error));
    uart_tx xmt (.clk(clk), .rst_n(rst_n), .tx_start(tx_start), .tx_data(tx_data),
                 .tx(tx), .busy(tx_busy), .done(tx_done));

    integer errs = 0;
    integer got_cnt = 0;
    reg [7:0] got;
    always @(posedge clk) if (rx_valid) begin got_cnt <= got_cnt + 1; got <= rx_data; end

    reg [7:0] pats [0:3];
    reg [7:0] cap;
    integer i, k;

    // Sample the TX line independently, at the centre of each bit.
    // Call immediately after the clock edge that accepted tx_start.
    task capture;
        integer j;
        begin
            repeat (CPB + CPB/2) @(posedge clk);
            for (j = 0; j < 8; j = j + 1) begin
                cap[j] = tx;
                repeat (CPB) @(posedge clk);
            end
        end
    endtask

    task start_tx(input [7:0] v);
        begin
            @(negedge clk); tx_data = v; tx_start = 1'b1;
            @(posedge clk); #1 tx_start = 1'b0;
        end
    endtask

    task send_rx(input [7:0] v, input real bit_ns);
        integer j;
        begin
            rx = 1'b0; #(bit_ns);
            for (j = 0; j < 8; j = j + 1) begin rx = v[j]; #(bit_ns); end
            rx = 1'b1; #(bit_ns);
        end
    endtask

    task check_rx_at(input integer pct);
        real bit_ns;
        integer j, ok;
        begin
            bit_ns = CPB * CLK_NS * (1.0 + pct / 100.0);
            ok = 0;
            for (j = 0; j < 4; j = j + 1) begin
                got_cnt = 0;
                send_rx(pats[j], bit_ns);
                #(CPB * CLK_NS * 2);
                if (got_cnt == 1 && got === pats[j]) ok = ok + 1;
            end
            if (ok != 4) begin
                errs = errs + 1;
                $display("FAIL RX at %0d%% baud error: %0d/4 frames correct", pct, ok);
            end else
                $display("PASS RX at %0d%% baud error: 4/4 frames correct", pct);
        end
    endtask

    initial begin
        pats[0] = 8'h35; pats[1] = 8'hCA; pats[2] = 8'h80; pats[3] = 8'h01;
        repeat (5) @(negedge clk); rst_n = 1'b1; repeat (5) @(negedge clk);

        // 1) TX bit order and timing, using non-symmetric bytes
        for (i = 0; i < 4; i = i + 1) begin
            start_tx(pats[i]);
            capture;
            repeat (CPB * 2) @(posedge clk);
            if (cap !== pats[i]) begin
                errs = errs + 1;
                $display("FAIL TX sent %02h but captured %02h", pats[i], cap);
            end else
                $display("PASS TX %02h captured correctly (LSB first)", pats[i]);
        end

        // 2) RX at nominal and at +/-4% baud error
        check_rx_at(0);
        check_rx_at(4);
        check_rx_at(-4);

        // 3) tx_start while busy must be ignored: no second frame appears
        start_tx(8'h3A);
        fork
            capture;
            begin
                repeat (CPB * 3 + 7) @(posedge clk);
                tx_data = 8'hFF; tx_start = 1'b1;
                @(posedge clk); #1 tx_start = 1'b0;
            end
        join
        repeat (CPB * 2) @(posedge clk);
        if (cap !== 8'h3A) begin
            errs = errs + 1; $display("FAIL busy test: frame corrupted, got %02h", cap);
        end else if (tx_busy !== 1'b0) begin
            errs = errs + 1; $display("FAIL busy test: still busy after frame");
        end else begin
            k = 0;
            repeat (CPB * 3) begin
                @(posedge clk);
                if (tx !== 1'b1) k = k + 1;
            end
            if (k != 0) begin
                errs = errs + 1; $display("FAIL busy test: a second frame was started");
            end else
                $display("PASS tx_start during busy ignored, no extra frame");
        end

        if (errs != 0) $fatal(1, "tb_uart_real_params: %0d check(s) failed", errs);
        $display("PASS: all real-parameter tests");
        $finish;
    end

    initial begin
        #100000000;
        $fatal(1, "tb_uart_real_params: watchdog timeout");
    end
endmodule
