`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/17 08:56:28
// Design Name: 
// Module Name: Decoder24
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
module Decoder24(
    output reg [3:0] CS_i,
    input [1:0] Addr_i );

    always @* begin
        case (Addr_i)
            2'b00: CS_i = 4'b0001; // CS_i[0] = 1, CS_i[1:3] = 0
            2'b01: CS_i = 4'b0010; // CS_i[1] = 1, CS_i[0,2,3] = 0
            2'b10: CS_i = 4'b0100; // CS_i[2] = 1, CS_i[0,1,3] = 0
            2'b11: CS_i = 4'b1000; // CS_i[3] = 1, CS_i[0:2] = 0
            default: CS_i = 4'b0000; // All CS_i bits are 0 (default)
        endcase
    end

endmodule