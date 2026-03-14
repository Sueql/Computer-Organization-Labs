`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/26 14:35:08
// Design Name: 
// Module Name: SLT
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
module SLT(F, A, B, EN);
    parameter N = 32;
    output reg[N-1:0] F;
    input [N-1:0] A, B;
    input EN;

    always @(A, B, EN) begin
        if(EN == 1 ) begin                     // 使用非阻塞赋值语句执行比较操作
            if(A < B) F = 1;
            else F = 0;
            end else begin  F <= 32'bz;   // 当EN不为1时，输出置为高阻态z，将F清零，不占用线路
        end
    end
endmodule