`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/25 15:42:06
// Design Name: 
// Module Name: sim_ALUDec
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
module sim_ALUDec;
  `default_nettype none
  reg [5:0] Funct;
  reg [1:0] ALUOp;
  reg [2:0] ALUControl;
  reg [2:0] ALUControlValue;  // 用于保存 ALUControl 的值

  always @* begin
    ALUControlValue = ALUControl; // 将 ALUControl 的值赋给 ALUControlValue
  end

  always @ (posedge ALUControlValue) begin
    $display("Funct=%b, ALUOp=%b, ALUControl=%b", Funct, ALUOp, ALUControlValue);
  end

  initial begin
    Funct = 6'b100000;  ALUOp = 2'b00; #10; ALUControl = 3'b010; #10;

    Funct = 6'b100010;  ALUOp = 2'b01; #10; ALUControl = 3'b110; #10;

    Funct = 6'b100100;  ALUOp = 2'b10; #10;  ALUControl = 3'b000;  #10;

    Funct = 6'b100101;  ALUOp = 2'b11;  #10;  ALUControl = 3'b001;  #10;

    Funct = 6'b101010;  ALUOp = 2'b00;#10; ALUControl = 3'b111; #10;

    $finish;
  end
endmodule