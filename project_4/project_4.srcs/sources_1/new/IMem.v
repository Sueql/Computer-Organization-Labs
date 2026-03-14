`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/12 14:21:52
// Design Name: 
// Module Name: IMem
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
`define DATA_WIDTH 16 
module IMem(
    input [5:0] A,
    output [`DATA_WIDTH-1:0] RD);
    
    parameter IMEM_SIZE = 64;
    reg [`DATA_WIDTH-1:0] RAM[IMEM_SIZE-1:0];
    
    initial
        $readmemh("c:\\memfile.dat",RAM);
        
    assign RD = RAM[A];
    
endmodule