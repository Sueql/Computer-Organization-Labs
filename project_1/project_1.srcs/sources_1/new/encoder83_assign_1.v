`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/22 16:15:33
// Design Name: 
// Module Name: encoder83_assign_1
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
module encoder83_assign_1(I, Y);  
    input I;  
    output Y;  
    wire[7:0] I;  
    reg[3:1] Y;  
    always @(*) begin  
        Y = I;  
    end  
endmodule