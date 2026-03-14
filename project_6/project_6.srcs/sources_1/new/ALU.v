`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/26 14:32:17
// Design Name: 
// Module Name: ALU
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
module ALU(
    input [3:0] ALUOp,                 // ALU操作控制
    input [31:0] A,                       // 输入1
    input [31:0] B,                       // 输入2
    output reg zero,                   // 运算结果result的标志：若result为0，则输出1，否则输出0
    output reg [31:0] result         // ALU运算结果
    );

      // 进行ALU计算
    always@(*)
     begin
        case (ALUOp)
            4'b0000 : result = A + B;          // 加
            4'b0001 : result = A - B;           // A减B
            4'b0010 : result = B - A;           // B减A
            4'b0011 : result = A | B;           // 或
            4'b0100 : result = A & B;          // 与
            4'b0101 : result = ~A & B;       // 非与
            4'b0110 : result = A ^ B;          // 异或
            4'b0111 : result = ~A ^ B;       // 同或
            default : result = 0;
        endcase
        // 设置zero
        if (result)  zero = 0;
        else  zero = 1;
     end

endmodule