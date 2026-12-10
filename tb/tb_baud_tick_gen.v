`timescale 1ns/1ps

module tb_baud_tick_gen;

    reg clk = 1'b0;
    reg rst_n = 1'b0;
    reg enable = 1'b0;
    wire tick;

    integer cycles = 0;
    integer pulses = 0;
    integer last_pulse_cycle = -1;

    baud_tick_gen #(
        .CLOCK_HZ(100),
        .BAUD_RATE(10)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .enable(enable),
        .tick(tick)
    );

    always #5 clk = ~clk;

    initial begin
        repeat (2) @(negedge clk);
        rst_n = 1'b1;
        enable = 1'b1;

        while (pulses < 5) begin
            @(posedge clk);
            #1;
            cycles = cycles + 1;

            if (tick) begin
                if (last_pulse_cycle >= 0 &&
                    cycles - last_pulse_cycle != 10) begin
                    $display(
                        "FAIL: tick interval was %0d cycles",
                        cycles - last_pulse_cycle
                    );
                    $fatal(1);
                end

                last_pulse_cycle = cycles;
                pulses = pulses + 1;
            end
        end

        enable = 1'b0;
        repeat (2) @(posedge clk);
        #1;

        if (tick !== 1'b0) begin
            $display("FAIL: tick remained high while disabled");
            $fatal(1);
        end

        $display("PASS: five baud ticks spaced 10 clocks apart");
        $finish;
    end

endmodule
