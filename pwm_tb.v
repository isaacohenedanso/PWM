`timescale 1ns / 1ps
module pwm_tb;

reg clk, rst;
reg [3: 0] rise, fall;
wire clk_out;

pwm uut (.clk(clk), .rst(rst), .rise(rise), .fall(fall), .clk_out(clk_out));

initial clk = 1'b0;
always
#20 clk = ~clk;

initial begin
    $monitor($time, " clk=%b, rst=%b, clk_out=%b, rise=%h, fall=%h", clk, rst, clk_out, rise, fall);
    $dumpfile("pwm.vcd");
    $dumpvars(0, pwm_tb);
    rst = 1'b1;
    rise = 4'b0000;
    fall = 4'b0000;
    #50 rst = 1'b0;

    rise = 4'b0100;
    fall = 4'b0010;
    #500 ;

    rise =4'b0010;
    fall = 4'b0100;
    #500;
    $finish;
end
endmodule
