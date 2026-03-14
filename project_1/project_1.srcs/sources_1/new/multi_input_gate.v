`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/22 15:12:46
// Design Name: 
// Module Name: multi_input_gate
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
module multi_input_gate (a, b, c, d, e, x);
    input a;
    input b;
    input c;
    input d;
    input e;
    output x;
    wire a, b, c, d, e, x;
assign x = ~(a & ~b & c & (d | e));
endmodule