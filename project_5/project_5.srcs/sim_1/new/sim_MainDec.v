`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/25 15:41:50
// Design Name: 
// Module Name: sim_MainDec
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
module sim_MainDec;
  `default_nettype none
  reg [5:0] Op;
  wire MemToReg, MemWrite, Branch, ALUsrc, RegDst, RegWrite, Jump;
  wire [1:0] ALUOp;
  MainDec UUT ( .Op(Op),  .MemToReg(MemToReg),
    .MemWrite(MemWrite),.Branch(Branch),
    .ALUsrc(ALUsrc), .RegDst(RegDst),
    .RegWrite(RegWrite),.Jump(Jump),  .ALUOp(ALUOp) );

  initial begin
    Op = 6'b000000;
    #10;
    $monitor("Op=%b, MemToReg=%b, MemWrite=%b, Branch=%b, ALUsrc=%b, RegDst=%b, RegWrite=%b, Jump=%b, ALUOp=%b",
            Op, MemToReg, MemWrite, Branch, ALUsrc, RegDst, RegWrite, Jump, ALUOp);
            
    Op = 6'b100011; 
    #10;
    $monitor("Op=%b, MemToReg=%b, MemWrite=%b, Branch=%b, ALUsrc=%b, RegDst=%b, RegWrite=%b, Jump=%b, ALUOp=%b",
            Op, MemToReg, MemWrite, Branch, ALUsrc, RegDst, RegWrite, Jump, ALUOp);

    Op = 6'b101011; 
    #10;
    $monitor("Op=%b, MemToReg=%b, MemWrite=%b, Branch=%b, ALUsrc=%b, RegDst=%b, RegWrite=%b, Jump=%b, ALUOp=%b",
            Op, MemToReg, MemWrite, Branch, ALUsrc, RegDst, RegWrite, Jump, ALUOp);
            
    Op = 6'b000100; 
    #10;
    $monitor("Op=%b, MemToReg=%b, MemWrite=%b, Branch=%b, ALUsrc=%b, RegDst=%b, RegWrite=%b, Jump=%b, ALUOp=%b",
            Op, MemToReg, MemWrite, Branch, ALUsrc, RegDst, RegWrite, Jump, ALUOp);
            
    $finish;
  end
endmodule