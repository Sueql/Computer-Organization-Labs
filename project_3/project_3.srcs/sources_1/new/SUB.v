`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/29 14:31:30
// Design Name: 
// Module Name: SUB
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
module SUB(F, CF, A, B, EN);
    parameter N = 32;
    output reg[N-1:0] F;
    output reg CF;
    input [N-1:0] A, B;
    input EN;

    always @(A, B, EN) begin
        if (EN == 1) begin
            // 计算 F = A - B
            F <= A - B;
            // 计算借位标志位 CF
            CF <= (A[N-1] & ~B[N-1]) | (~F[N-1] & B[N-1]);
        end else begin
            F <= 32'bz; 
            CF <= 1'bz;      // 当EN不为1时,输出F置为高阻态(z),借位标志位CF置为高阻态 (z)
        end
    end
endmodule