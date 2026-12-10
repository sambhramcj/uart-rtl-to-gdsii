 `timescale 1ns/1ps

module tb_uart_bit_timing;
initial begin
    $dumpfile("uart_bit_timing.vcd");
    $dumpvars(0, tb_uart_bit_timing);
end
    reg clk = 1'b0;
    reg rst_n = 1'b0;
    reg tx_start = 1'b0;
    reg [7:0] tx_data = 8'hA5;

    wire tx;
    wire busy;
    wire done;

    integer i;
    integer errors = 0;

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

    initial begin
        repeat (4) @(negedge clk);
        rst_n = 1'b1;
        repeat (2) @(negedge clk);

        tx_start = 1'b1;
        @(negedge clk);
        tx_start = 1'b0;

        // The start bit must be low for its full bit period.
        repeat (5) @(negedge clk);
        if (tx !== 1'b0) begin
            $display("FAIL: start bit");
            errors = errors + 1;
        end

        // Sample the centre of each data bit.
        repeat (5) @(negedge clk);

        for (i = 0; i < 8; i = i + 1) begin
            if (tx !== tx_data[i]) begin
                $display(
                    "FAIL: data bit %0d expected %b got %b",
                    i, tx_data[i], tx
                );
                errors = errors + 1;
            end

            if (i != 7)
                repeat (10) @(negedge clk);
        end

        // The stop bit must be high.
        repeat (10) @(negedge clk);
        if (tx !== 1'b1) begin
            $display("FAIL: stop bit");
            errors = errors + 1;
        end

        wait (done === 1'b1);

        if (errors == 0)
            $display("PASS: start, eight data bits, and stop bit verified");
        else begin
            $display("FAIL: %0d bit checks failed", errors);
            $fatal(1);
        end

        $finish;
    end

    initial begin
        #2000;
        $display("FAIL: timing test timed out");
        $fatal(1);
    end

endmodule
