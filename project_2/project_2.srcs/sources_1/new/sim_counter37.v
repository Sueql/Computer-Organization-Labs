`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/28 21:09:24
// Design Name: 
// Module Name: sim_counter37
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
module sim_counter37;
  reg CLK;
  reg CRP, CRT, PE, CR;
  reg [6:0] D;
  wire TC;
  wire [6:0] Q;
  counter37 uut (
    .CRP(CRP), .CRT(CRT), .PE(PE),  .CLK(CLK),  .CR(CR),  .D(D),  .TC(TC),  .Q(Q)
  );
  always begin
    #5 CLK = ~CLK;
  end
  initial begin
    CLK = 0;CRP = 0; CRT = 0; PE = 0; CR = 1;
    D = 7'b0000001;
    #10 CR = 0; #15 PE = 1;#20 D = 7'b0011010;
    #30 CRT = 1;  #50 PE = 0;

    #100 $display("Time = %0t, Q = %d, TC = %b", $time, Q, TC);
    #10 CLK = 1;#10 CLK = 0; #10 CLK = 1;
     #10 CLK = 0;#10 CLK = 1;#10 CLK = 0;#10 CLK = 1;
    $finish;
  end
endmodule