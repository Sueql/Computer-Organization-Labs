`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/22 16:42:07
// Design Name: 
// Module Name: encoder83_assign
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
module encoder83_assign(I, Y);
    input [7:0] I;
    output [3:1] Y;
    assign Y = (I[7]) ? 3'b111 :
              (I[6]) ? 3'b110 :
              (I[5]) ? 3'b101 :
              (I[4]) ? 3'b100 :
              (I[3]) ? 3'b011 :
              (I[2]) ? 3'b010 :
              (I[1]) ? 3'b001 :
                       3'b000;
endmodule