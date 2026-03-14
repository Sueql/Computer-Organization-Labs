`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/26 14:33:44
// Design Name: 
// Module Name: Decoder38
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
module Decoder38(OP, EN);
    input [2:0] OP;             // 3位操作码输入
    output [7:0] EN;          // 8位使能信号输出

assign EN = 
           (OP == 3'b0000) ? 8'b00000001 :                // ALU_AND
           (OP == 3'b0001) ? 8'b00000010 :                // ALU_OR
           (OP == 3'b0010) ? 8'b00000100 :                // ALU_XOR
           (OP == 3'b0011) ? 8'b00001000 :                // ALU_NOR
           (OP == 3'b0100) ? 8'b00010000 :                // ALU_ADD
           (OP == 3'b0101) ? 8'b00100000 :                // ALU_SUB
           (OP == 3'b0110) ? 8'b01000000 :                // ALU_SLT
           (OP == 3'b0111) ? 8'b10000000 :                // ALU_SLL
           8'b00000000;                                            // 默认情况

endmodule