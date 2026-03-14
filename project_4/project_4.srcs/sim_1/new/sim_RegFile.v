`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/17 09:30:02
// Design Name: 
// Module Name: sim_RegFile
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
module sim_RegFile;
   reg CLK = 0;
   reg WE3 = 1; 
   reg [4:0] RA1 = 2; 
   reg [4:0] RA2 = 3; 
   reg [4:0] WA3 = 1; 
   reg [31:0] WD3 = 32'hABCDE123; 
   RegFile #(5) dut ( .CLK(CLK),  .WE3(WE3),   
    .RA1(RA1), .RA2(RA2), . WA3(WA3), 
    .WD3(WD3),   .RD1(RD1),   .RD2(RD2)  );
    
initial begin
          #5 WE3 = 1;
          #5 RA1 = 2;
          #5 RA2 = 3;
          #5 WA3 = 1;
          #5 WD3 = 32'hABCDE123;
    
          #5 WE3 = 1;
          #5 WA3 = 3;
          #5 WD3 = 32'h12345678;
    
          #5 WE3 = 0;
          #5 RA1 = 3;
          #5 RA2 = 0;

          #5 WE3 = 0;
          #5 RA1 = 2;
          #5 RA2 = 0;

          #5 $finish;
       end
    always #5 CLK = ~CLK;
endmodule