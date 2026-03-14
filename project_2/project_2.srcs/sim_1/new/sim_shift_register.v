`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/28 20:49:20
// Design Name: 
// Module Name: sim_shift_register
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
module sim_shift_register;
    reg S1, S0, Dsl, Dsr, CLK, CR;
    reg [3:0] D;
    wire [3:0] Q;
    shift_register dut (
        .S1(S1),
        .S0(S0),
        .Dsl(Dsl),
        .Dsr(Dsr),
        .CLK(CLK),
        .CR(CR),
        .D(D),
        .Q(Q)
    );
    initial begin
        S1 = 0; S0 = 0; Dsl = 0;
        Dsr = 0;CLK = 0;CR = 0;
        #5 CR = 1; #5 CR = 0; 
        #5 S1 = 0;  #5 S0 = 1;
        #5 Dsl = 1;  #5 Dsr = 0;
        #5 D = 4'b1101; 
        #100 $finish; 
    end
    always #5 CLK = ~CLK; 
endmodule