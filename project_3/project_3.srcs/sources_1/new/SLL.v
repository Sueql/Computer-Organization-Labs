`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/28 17:33:43
// Design Name: 
// Module Name: SLL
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
module SLL(F, A, B, EN);     //逻辑左移，B逻辑左移A所指定的位数（将B左移A位）
    parameter N = 32 ;
    output  reg[N-1:0] F;
    input [N-1:0] A, B;
    input EN;
    always @(A, B, EN) begin
        if(EN == 1)  F <=B <<A ;
        else F <= 32'bz;       //使能无效时，输出F置为高阻态z，不占用线路
    end
endmodule