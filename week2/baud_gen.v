verilog

`timescale 1ns/1ps

module baud_gen #(
    parameter integer CLKS_PER_BIT = 5208
)(
    input  wire clk,
    input  wire rst_n,
    output reg  baud_tick
);
    integer count;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count     <= 0;
            baud_tick <= 1'b0;
        end else if (count == CLKS_PER_BIT - 1) begin
            count     <= 0;
            baud_tick <= 1'b1;
        end else begin
            count     <= count + 1;
            baud_tick <= 1'b0;
        end
    end
endmodule

module uart_tx #(
    parameter integer CLKS_PER_BIT = 5208
)(
    input  wire       clk,
    input  wire       rst_n,
    input  wire       tx_start,
    input  wire [7:0] data_in,
    output reg        tx,
    output wire       busy,
    output reg        tx_done
);
    localparam [1:0] IDLE  = 2'd0,
                     START = 2'd1,
                     DATA  = 2'd2,
                     STOP  = 2'd3;

    reg [1:0] state;
    reg [7:0] shift_reg;
    reg [2:0] bit_idx;

    wire baud_tick;

    baud_gen #(.CLKS_PER_BIT(CLKS_PER_BIT)) u_baud (
        .clk       (clk),
        .rst_n     (rst_n),
        .baud_tick (baud_tick)
    );

    assign busy = (state != IDLE);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state     <= IDLE;
            shift_reg <= 8'h00;
            bit_idx   <= 3'd0;
            tx        <= 1'b1; // UART idle is high
            tx_done   <= 1'b0;
        end else begin
            tx_done <= 1'b0; // single-cycle pulse

            case (state)
                IDLE: begin
                    tx <= 1'b1;
                    if (tx_start) begin
                        shift_reg <= data_in;
                        bit_idx   <= 3'd0;
                        state     <= START;
                    end
                end

                START: begin
                    tx <= 1'b0; // start bit
                    if (baud_tick) begin
                        state <= DATA;
                    end
                end

                DATA: begin
                    tx <= shift_reg[0]; // LSB first
                    if (baud_tick) begin
                        shift_reg <= {1'b0, shift_reg[7:1]};
                        if (bit_idx == 3'd7) begin
                            state <= STOP;
                        end else begin
                            bit_idx <= bit_idx + 3'd1;
                        end
                    end
                end

                STOP: begin
                    tx <= 1'b1; // stop bit
                    if (baud_tick) begin
                        tx_done <= 1'b1;
                        state   <= IDLE;
                    end
                end

                default: state <= IDLE;
            endcase
        end
    end
endmodule
