`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/28 22:10:49
// Design Name: 
// Module Name: sim_FSM_case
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
module sim_FSM_case;
    reg clk;
    reg reset;
    wire y;
    FSM_case uut (
        .clk(clk),
        .reset(reset),
        .y(y)
    );
    
    always begin
        #5 clk = ~clk; 
    end
    
    initial begin
        clk = 0;
        reset = 0;
        $dumpfile("FSM_case.vcd");
        $dumpvars(0, sim_FSM_case);
        reset = 1;
        #10 reset = 0;
        #30 $finish;
    end
endmodule
