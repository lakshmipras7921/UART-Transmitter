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
