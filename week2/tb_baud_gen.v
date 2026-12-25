`timescale 1ns/1ps

module tb_baud_gen;

    reg clk = 0;
    reg rst_n = 0;

    wire tick_9600;
    wire tick_115200;

    baud_gen #(.CLKS_PER_BIT(5208)) baud1 (
        .clk(clk),
        .rst_n(rst_n),
        .baud_tick(tick_9600)
    );

    baud_gen #(.CLKS_PER_BIT(434)) baud2 (
        .clk(clk),
        .rst_n(rst_n),
        .baud_tick(tick_115200)
    );

    always #10 clk = ~clk;

    initial begin
        $dumpfile("baud_test.vcd");
        $dumpvars(0, tb_baud_gen);

        #100;
        rst_n = 1;

        #220000;
        $finish;
    end
time t1_9600, t2_9600;
time t1_115200, t2_115200;

initial begin
    @(posedge tick_9600);
    t1_9600 = $time;
    @(posedge tick_9600);
    t2_9600 = $time;
    $display("9600 Period = %0d ns", t2_9600-t1_9600);
end

initial begin
    @(posedge tick_115200);
    t1_115200 = $time;
    @(posedge tick_115200);
    t2_115200 = $time;
    $display("115200 Period = %0d ns", t2_115200-t1_115200);
end
endmodule
