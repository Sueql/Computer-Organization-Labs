`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/28 22:23:38
// Design Name: 
// Module Name: sim_FSM_cf
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module sim_FSM_cf;
    reg clk;
    reg reset;
    reg a;
    wire y;
    FSM_cf uut (
        .clk(clk), .reset(reset), .a(a), .y(y)
    );
    always begin
        #5 clk = ~clk; 
    end
    initial begin
        clk = 0;
        reset = 0;
        a = 0;
        $dumpfile("FSM_cf.vcd");
        $dumpvars(0, sim_FSM_cf);
        reset = 1;
        #10 reset = 0;
        #20 a = 1;   #20 a = 0;  #20 a = 1;
        #100 $finish;
    end
endmodule