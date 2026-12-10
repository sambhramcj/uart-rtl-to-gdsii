`timescale 1ns/1ps

module tb_uart;

    reg clk = 1'b0;
    reg rst_n = 1'b0;
    reg tx_start = 1'b0;
    reg [7:0] tx_data = 8'h00;

    wire tx;
    wire tx_busy;
    wire tx_done;
    wire [7:0] rx_data;
    wire rx_valid;

    integer i;
    integer received_count;

    uart_tx #(
        .CLOCK_HZ(100),
        .BAUD_RATE(10)
    ) transmitter (
        .clk(clk),
        .rst_n(rst_n),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .busy(tx_busy),
        .done(tx_done)
    );

    uart_rx #(
        .CLOCK_HZ(100),
        .BAUD_RATE(10)
    ) receiver (
        .clk(clk),
        .rst_n(rst_n),
        .rx(tx),
        .rx_data(rx_data),
        .rx_valid(rx_valid)
    );

    always #5 clk = ~clk;

    initial begin
        received_count = 0;

        repeat (4) @(negedge clk);
        rst_n = 1'b1;
        repeat (4) @(negedge clk);

        for (i = 0; i < 256; i = i + 1) begin
            @(negedge clk);
            tx_data = i;
            tx_start = 1'b1;

            @(negedge clk);
            tx_start = 1'b0;

            wait (rx_valid === 1'b1);
            #1;

            if (rx_data !== i[7:0]) begin
                $display(
                    "FAIL: sent %02h, received %02h",
                    i[7:0], rx_data
                );
                $fatal(1);
            end

            received_count = received_count + 1;

            wait (tx_done === 1'b1);
            @(negedge clk);

            if (i % 32 == 31)
                $display("Progress: %0d / 256 bytes verified",
                         received_count);
        end

        $display(
            "PASS: all %0d byte values passed UART loopback",
            received_count
        );
        $finish;
    end

    initial begin
        #300000;
        $display("FAIL: exhaustive loopback test timed out");
        $fatal(1);
    end

endmodule
