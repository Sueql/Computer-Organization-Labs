`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/25 15:42:24
// Design Name: 
// Module Name: sim_Controller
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
module sim_Controller;
  reg [5:0] Op, Funct;
  reg Zero;
  wire MemToReg, MemWrite, PCSrc, ALUSrc, RegDst, RegWrite, Jump;
  wire [2:0] ALUControl;

  Controller UUT ( .Op(Op), .Funct(Funct), .Zero(Zero), .MemToReg(MemToReg),
   .MemWrite(MemWrite), .PCSrc(PCSrc), .ALUSrc(ALUSrc),
   .RegDst(RegDst), .RegWrite(RegWrite),.Jump(Jump),
   .ALUControl(ALUControl) );

  initial begin
    Op = 6'b100011;  Funct = 6'b000000;  Zero = 1'b0; #10;
    Op = 6'b000100;   Funct = 6'b000000;  Zero = 1'b1;  #10;
    Op = 6'b000000;  Funct = 6'b100000;   Zero = 1'b0; #10;
    $finish;
  end
endmodule