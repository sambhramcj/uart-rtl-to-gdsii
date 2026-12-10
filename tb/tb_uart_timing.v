`timescale 1ns/1ps

module tb_uart_timing;

    reg clk = 1'b0;
    reg rst_n = 1'b0;
    reg tx_start = 1'b0;
    reg [7:0] tx_data = 8'hA5;

    wire tx;
    wire busy;
    wire done;

    integer cycle_count = 0;
    integer last_transition_cycle = -1;
    integer transition_count = 0;
    integer interval;

    uart_tx #(
        .CLOCK_HZ(100),
        .BAUD_RATE(10)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .busy(busy),
        .done(done)
    );

    always #5 clk = ~clk;

    always @(posedge clk) begin
        cycle_count = cycle_count + 1;
    end

    always @(tx) begin
        if (rst_n) begin
            if (last_transition_cycle >= 0) begin
                interval = cycle_count - last_transition_cycle;
                $display(
                    "TX transition %0d: cycle=%0d, interval=%0d clocks, tx=%b",
                    transition_count,
                    cycle_count,
                    interval,
                    tx
                );
            end

            last_transition_cycle = cycle_count;
            transition_count = transition_count + 1;
        end
    end

    initial begin
        repeat (4) @(negedge clk);
        rst_n = 1'b1;
        repeat (2) @(negedge clk);

        tx_start = 1'b1;
        @(negedge clk);
        tx_start = 1'b0;

        wait (done === 1'b1);
        #1;

        $display("Timing observation complete.");
        $display("Inspect transition intervals above.");
        $finish;
    end

    initial begin
        #2000;
        $display("FAIL: timing test timed out");
        $fatal(1);
    end

endmodule
