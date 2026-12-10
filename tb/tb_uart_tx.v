`timescale 1ns/1ps

module tb_uart_tx;

    reg clk = 1'b0;
    reg rst_n = 1'b0;
    reg tx_start = 1'b0;
    reg [7:0] tx_data = 8'h00;

    wire tx;
    wire busy;
    wire done;

    integer i;
    reg [7:0] received;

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
        received = 8'b0;

        repeat (3) @(negedge clk);
        rst_n = 1'b1;
        repeat (2) @(negedge clk);

        tx_data = 8'hA5;
        tx_start = 1'b1;
        @(negedge clk);
        tx_start = 1'b0;

        if (tx !== 1'b0) begin
            $display("FAIL: start bit was not low");
            $fatal(1);
        end

        // Wait to sample near the centre of the first data bit.
        repeat (15) @(posedge clk);
        #1;

        for (i = 0; i < 8; i = i + 1) begin
            received[i] = tx;

            if (i != 7) begin
                repeat (10) @(posedge clk);
                #1;
            end
        end

        if (received !== 8'hA5) begin
            $display("FAIL: expected A5, sampled %02h", received);
            $fatal(1);
        end

        // Wait for the transmitter to finish the complete stop bit.
        wait (done === 1'b1);
        #1;

        if (tx !== 1'b1) begin
            $display("FAIL: TX line was not idle-high at completion");
            $fatal(1);
        end

        if (busy !== 1'b0 || done !== 1'b1) begin
            $display("FAIL: expected busy=0 and done=1; busy=%b done=%b",
                     busy, done);
            $fatal(1);
        end

        $display("PASS: UART transmitted 8'hA5 correctly");
        $finish;
    end

    initial begin
        #2000;
        $display("FAIL: test timed out");
        $fatal(1);
    end

endmodule
