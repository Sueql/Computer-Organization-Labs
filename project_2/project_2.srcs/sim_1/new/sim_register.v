`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/28 20:37:24
// Design Name: 
// Module Name: sim_register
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
module sim_register;
    reg [7:0] D;
    reg OE, CLK;
    wire [7:0] Q;
    register dut (.Q(Q), .D(D[8:1]), .OE(OE), .CLK(CLK));

    initial begin
        D = 9'b0;
        OE = 0;
        CLK = 0;
        #5 D = 9'b110011001; 
        #5 OE = 1;
        #5 OE = 0;
        #5 D = 9'b101010101; 
        #100 $finish; 
    end
    always #5 CLK = ~CLK; 
endmodule