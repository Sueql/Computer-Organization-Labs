`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/29 16:51:53
// Design Name: 
// Module Name: sim_ALU_8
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
module sim_ALU_8;
     reg [31:0] A, B;
     reg [3:0] OP;
     wire [31:0] F;
     wire CF;
     ALU_8 ALU_8t(.F(F),  .CF(CF), .A(A),  .B(B), .OP(OP));
     initial begin
        // ≤‚ ‘À„ ˝º”∑®
        OP = 4'b0100;
        A = 32'b0000_0000;
        B = 32'b0000_0000;
        #10 A = 32'b0000_0001; B = 32'b0000_0001;
        #10 A = 32'b1001_0001; B = 32'b1010_0001;
        #10 A = 32'b1100_0001; B = 32'b0100_0001;
        #10 A = 32'b1101_0001; B = 32'b0110_0001;
        #50 $finish; 
     end

     always begin
        $display("A = %b, B = %b, F = %b, CF = %b", A, B, F, CF);
        #10;
     end
     
endmodule