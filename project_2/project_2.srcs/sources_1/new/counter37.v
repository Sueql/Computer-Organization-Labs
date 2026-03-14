`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/28 21:06:00
// Design Name: 
// Module Name: counter37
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
module counter37(CRP, CRT, PE, CLK, CR, D, TC, Q);
    parameter N = 7;
    parameter M = 37;
    input CRP, CRT, PE, CLK, CR;
    input [N-1:0] D;
    output reg TC;
    output reg [6:0] Q;
    
    wire [5:0] CE;
    assign CE = CRP & CRT;
    always @(posedge CLK, negedge CR)
        if(~CR) begin
            Q <= 0;
            TC = 0;
        end
        else if(~PE)
            Q <= D;
        else if(CE) begin
            if(Q == 36) begin
                TC <= 1;
                Q <= 0;
            end
            else
                Q <= Q + 1;
        end
        else
            Q <= Q;
endmodule