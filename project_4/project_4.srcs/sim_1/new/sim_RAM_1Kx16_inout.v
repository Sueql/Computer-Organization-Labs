`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/17 08:52:27
// Design Name: 
// Module Name: sim_RAM_1Kx16_inout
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
module sim_RAM_1Kx16_inout;
  parameter Addr_Width = 10;
  parameter Data_Width = 16;
  parameter SIZE = 2 ** Addr_Width;
  reg [Addr_Width-1:0] Addr;
  reg Rst, R_W, CS, CLK;
  RAM_1Kx16_inout  RAM_1Kx16_inout_r(, Addr, Rst, R_W, CS, CLK, Data);
  assign Data = (R_W) ? 16'bz : 16'hFFFF_FFFF; 

  initial begin
    Rst = 0;  R_W = 0;  CS = 0;  CLK = 0;
    #10 CS = 1;  #5 Addr = 8;   #5 R_W = 1;  #5 CS = 0;
    #10 CS = 1;  #5 Addr = 12;  #5 R_W = 1;    #5 CS = 0;   
    #10 CS = 1; #5 Addr = 20;  #5 R_W = 0;  #5 CS = 0; 
    #10 CS = 1; #5 Addr = 24;  #5 R_W = 0;  #5 CS = 0;
    #50 $finish;
  end
  always #5 CLK = ~CLK;
endmodule