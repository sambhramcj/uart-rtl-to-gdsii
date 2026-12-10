`timescale 1ns/1ps

module baud_tick_gen #(
    parameter integer CLOCK_HZ = 50000000,
    parameter integer BAUD_RATE = 115200
) (
    input  wire clk,
    input  wire rst_n,
    input  wire enable,
    output wire tick
);

    localparam integer CLKS_PER_BIT =
        (CLOCK_HZ + BAUD_RATE / 2) / BAUD_RATE;

    localparam integer COUNTER_WIDTH =
        (CLKS_PER_BIT <= 2) ? 1 : $clog2(CLKS_PER_BIT);

    reg [COUNTER_WIDTH-1:0] counter;
    localparam [COUNTER_WIDTH-1:0] LAST_COUNT =
        COUNTER_WIDTH'(CLKS_PER_BIT - 1);

    // Assert tick during the final count cycle.
    // Sequential logic consumes it at the next active clock edge.
    assign tick = enable && (counter == LAST_COUNT);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter <= {COUNTER_WIDTH{1'b0}};
        end else if (!enable) begin
            counter <= {COUNTER_WIDTH{1'b0}};
        end else if (counter == LAST_COUNT) begin
            counter <= {COUNTER_WIDTH{1'b0}};
        end else begin
            counter <= counter + 1'b1;
        end
    end

endmodule
