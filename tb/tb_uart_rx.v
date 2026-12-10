`timescale 1ns/1ps

module tb_uart_rx;

    reg clk = 1'b0;
    reg rst_n = 1'b0;
    reg rx = 1'b1;

    wire [7:0] rx_data;
    wire rx_valid;

    integer i;
    reg [7:0] test_data;

    uart_rx #(
        .CLOCK_HZ(100),
        .BAUD_RATE(10)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .rx(rx),
        .rx_data(rx_data),
        .rx_valid(rx_valid)
    );

    always #5 clk = ~clk;

    task send_byte;
        input [7:0] value;
        integer j;
        begin
            // Start bit
            rx = 1'b0;
            repeat (10) @(negedge clk);

            // Eight data bits, least-significant bit first
            for (j = 0; j < 8; j = j + 1) begin
                rx = value[j];
                repeat (10) @(negedge clk);
            end

            // Stop bit
            rx = 1'b1;
            repeat (10) @(negedge clk);
        end
    endtask

    initial begin
        test_data = 8'hA5;

        repeat (4) @(negedge clk);
        rst_n = 1'b1;
        repeat (4) @(negedge clk);

        fork
            send_byte(test_data);
            begin
                wait (rx_valid === 1'b1);
                #1;

                if (rx_data !== test_data) begin
                    $display("FAIL: expected %02h, received %02h",
                             test_data, rx_data);
                    $fatal(1);
                end

                $display("PASS: UART receiver correctly received %02h",
                         rx_data);
            end
        join

        $finish;
    end

    initial begin
        #3000;
        $display("FAIL: receiver test timed out");
        $fatal(1);
    end

endmodule
