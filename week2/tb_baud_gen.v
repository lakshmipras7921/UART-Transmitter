`timescale 1ns/1ps

module tb;
    localparam integer CLKS_PER_BIT = 5208; // 50 MHz / 9600 baud

    reg        clk = 1'b0;
    reg        rst_n;
    reg        tx_start;
    reg  [7:0] data_in;
    wire       tx;
    wire       busy;
    wire       tx_done;

    uart_tx #(.CLKS_PER_BIT(CLKS_PER_BIT)) dut (
        .clk      (clk),
        .rst_n    (rst_n),
        .tx_start (tx_start),
        .data_in  (data_in),
        .tx       (tx),
        .busy     (busy),
        .tx_done  (tx_done)
    );

    // 50 MHz clock (20 ns period)
    always #10 clk = ~clk;

    initial begin
        $dumpfile("uart_tx.vcd");
        $dumpvars(0, tb.tx, tb.busy, tb.tx_done,
          tb.tx_start, tb.data_in, tb.rst_n,
          tb.dut.state, tb.dut.bit_idx, tb.dut.baud_tick);   

        rst_n    = 1'b0;
        tx_start = 1'b0;
        data_in  = 8'h00;

        #100;
        rst_n = 1'b1;

      @(negedge clk);
        data_in  = 8'hA5; // 1010_0101 -> LSB first: 1,0,1,0,0,1,0,1
        tx_start = 1'b1;
      @(negedge clk);
        tx_start = 1'b0;

        @(posedge tx_done);
        #50000; // keep idle line visible in EPWave
        $finish;
    end
endmodule
