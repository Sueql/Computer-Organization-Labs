`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/17 09:21:20
// Design Name: 
// Module Name: sim_IMem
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
module sim_IMem;

  reg [5:0] A;
  wire [`DATA_WIDTH-1:0] RD;

  IMem #(16) imem_inst (
    .A(A), .RD(RD) );

  initial begin
    $dumpfile("sim_IMem.vcd");
    $dumpvars(0, sim_IMem);

    A = 0; #10; A = 1; #10; A = 2; #10; A = 3; #10; A = 4; #10; A = 5; #10;

    $stop;
  end

endmodule