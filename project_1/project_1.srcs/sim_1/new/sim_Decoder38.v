`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/22 12:39:47
// Design Name: 
// Module Name: sim_Decoder38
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
module sim_Decoder38;
    reg [3:1] A;
    wire [7:0] Y;
    Decoder38 test(.A(A),.Y(Y));
    initial fork
        A = 3'b000;
        repeat (56) #10 A = A + 1;
        join
endmodule