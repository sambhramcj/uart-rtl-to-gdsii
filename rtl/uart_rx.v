`timescale 1ns/1ps

module uart_rx #(
    parameter integer CLOCK_HZ = 50000000,
    parameter integer BAUD_RATE = 115200
) (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       rx,
    output reg  [7:0] rx_data,
    output reg        rx_valid,
    output reg        frame_error
);

    // Requires at least 4 clocks per bit (16 or more is recommended in practice).
    localparam integer CLKS_PER_BIT =
        (CLOCK_HZ + BAUD_RATE / 2) / BAUD_RATE;

    localparam integer COUNTER_WIDTH =
        (CLKS_PER_BIT <= 2) ? 1 : $clog2(CLKS_PER_BIT);

    localparam integer HALF_BIT = CLKS_PER_BIT / 2;

    // The terminal-count compare is registered one cycle early ("hit"), so the
    // wide equality compare is no longer in series with the counter reload
    // logic. These constants are the counter values one cycle BEFORE each
    // terminal count: hit rises exactly when the counter reaches the terminal.
    localparam [COUNTER_WIDTH-1:0] LAST_MINUS1 =
        COUNTER_WIDTH'(CLKS_PER_BIT - 2);
    localparam [COUNTER_WIDTH-1:0] HALF_MINUS1 =
        COUNTER_WIDTH'(HALF_BIT - 2);

    localparam [2:0] IDLE      = 3'd0;
    localparam [2:0] START     = 3'd1;
    localparam [2:0] DATA      = 3'd2;
    localparam [2:0] STOP      = 3'd3;
    localparam [2:0] WAIT_IDLE = 3'd4;

    reg [2:0] state;
    reg [COUNTER_WIDTH-1:0] counter;
    reg [2:0] bit_index;
    reg [7:0] data_reg;
    reg       hit;          // high when counter equals this state's terminal count

    // Synchronize the asynchronous serial input to the system clock.
    reg rx_sync1;
    reg rx_sync2;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_sync1 <= 1'b1;
            rx_sync2 <= 1'b1;
        end else begin
            rx_sync1 <= rx;
            rx_sync2 <= rx_sync1;
        end
    end

    // Registered terminal-count flag.
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            hit <= 1'b0;
        end else begin
            case (state)
                START:      hit <= (counter == HALF_MINUS1);
                DATA, STOP: hit <= (counter == LAST_MINUS1);
                default:    hit <= 1'b0;
            endcase
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state       <= IDLE;
            counter     <= {COUNTER_WIDTH{1'b0}};
            bit_index   <= 3'b0;
            data_reg    <= 8'b0;
            rx_data     <= 8'b0;
            rx_valid    <= 1'b0;
            frame_error <= 1'b0;
        end else begin
            rx_valid    <= 1'b0;
            frame_error <= 1'b0;

            case (state)
                IDLE: begin
                    counter <= {COUNTER_WIDTH{1'b0}};
                    if (rx_sync2 == 1'b0)
                        state <= START;
                end

                START: begin
                    if (hit) begin
                        counter <= {COUNTER_WIDTH{1'b0}};

                        if (rx_sync2 == 1'b0) begin
                            bit_index <= 3'd0;
                            state     <= DATA;
                        end else begin
                            state <= IDLE;   // glitch, not a real start bit
                        end
                    end else begin
                        counter <= counter + 1'b1;
                    end
                end

                DATA: begin
                    if (hit) begin
                        counter <= {COUNTER_WIDTH{1'b0}};
                        data_reg[bit_index] <= rx_sync2;

                        if (bit_index == 3'd7)
                            state <= STOP;
                        else
                            bit_index <= bit_index + 1'b1;
                    end else begin
                        counter <= counter + 1'b1;
                    end
                end

                STOP: begin
                    if (hit) begin
                        counter <= {COUNTER_WIDTH{1'b0}};

                        if (rx_sync2 == 1'b1) begin
                            rx_data  <= data_reg;
                            rx_valid <= 1'b1;
                            state    <= IDLE;
                        end else begin
                            frame_error <= 1'b1;
                            state       <= WAIT_IDLE;
                        end
                    end else begin
                        counter <= counter + 1'b1;
                    end
                end

                // After a framing error, do not re-arm until the line is high
                // again (a held-low line is a break, not a new start bit).
                WAIT_IDLE: begin
                    counter <= {COUNTER_WIDTH{1'b0}};
                    if (rx_sync2 == 1'b1)
                        state <= IDLE;
                end

                default: begin
                    state   <= IDLE;
                    counter <= {COUNTER_WIDTH{1'b0}};
                end
            endcase
        end
    end

endmodule
