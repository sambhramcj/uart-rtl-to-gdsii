`timescale 1ns/1ps

module tb_uart_rx_errors;

    reg clk = 1'b0;
    reg rst_n = 1'b0;
    reg rx = 1'b1;

    wire [7:0] rx_data;
    wire rx_valid;

    integer valid_count = 0;
    integer j;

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

    always @(posedge clk) begin
        if (rx_valid)
            valid_count = valid_count + 1;
    end

    task send_bad_frame;
        input [7:0] value;
        integer k;
        begin
            rx = 1'b0;
            repeat (10) @(negedge clk);

            for (k = 0; k < 8; k = k + 1) begin
                rx = value[k];
                repeat (10) @(negedge clk);
            end

            // Invalid stop bit: must be high, but is held low.
            rx = 1'b0;
            repeat (10) @(negedge clk);

            rx = 1'b1;
            repeat (4) @(negedge clk);
        end
    endtask

    task send_good_frame;
        input [7:0] value;
        integer k;
        begin
            rx = 1'b0;
            repeat (10) @(negedge clk);

            for (k = 0; k < 8; k = k + 1) begin
                rx = value[k];
                repeat (10) @(negedge clk);
            end

            rx = 1'b1;
            repeat (10) @(negedge clk);
        end
    endtask

    initial begin
        repeat (4) @(negedge clk);
        rst_n = 1'b1;
        repeat (4) @(negedge clk);

        send_bad_frame(8'hA5);

        if (valid_count != 0) begin
            $display("FAIL: invalid stop bit produced rx_valid");
            $fatal(1);
        end

        $display("PASS: frame with invalid stop bit was rejected");

        fork
            send_good_frame(8'h3C);
            begin
                wait (rx_valid === 1'b1);
                #1;

                if (rx_data !== 8'h3C) begin
                    $display("FAIL: expected 3C after recovery, got %02h",
                             rx_data);
                    $fatal(1);
                end
            end
        join

        if (valid_count != 1) begin
            $display("FAIL: expected exactly one valid frame, got %0d",
                     valid_count);
            $fatal(1);
        end

        $display("PASS: receiver recovered and received 3C");
        $finish;
    end

    initial begin
        #5000;
        $display("FAIL: framing-error test timed out");
        $fatal(1);
    end

endmodule
