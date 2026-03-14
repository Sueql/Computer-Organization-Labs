`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/17 09:03:44
// Design Name: 
// Module Name: sim_RAM_4Kx32_inout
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
module sim_RAM_4Kx32_inout;
  reg [11:0] Addr;
  reg Rst, R_W, CS, CLK;
  
  RAM_4Kx32_inout RAM_4Kx32_inout_r(Addr, Rst, R_W, CS, CLK, Data);
  assign Data = (R_W) ? 32'bz : 32'hFFFF_FFFF; 
  
  initial begin
    Rst = 0; R_W = 0; CS = 0; CLK = 0;
    // 写入数据到地址0
    Addr = 12'h000; R_W = 0; CS = 1; #10;
    // 读取从地址0的数据
    R_W = 1; CS = 1; #10;
    // 写入数据到地址1
    Addr = 12'h001; R_W = 0; CS = 1; #10;
    // 读取从地址1的数据
    R_W = 1; CS = 1; #10;
    $finish;
  end
endmodule