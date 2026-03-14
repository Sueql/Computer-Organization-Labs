`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/15 15:38:56
// Design Name: 
// Module Name: encoder83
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
module encoder83(input [7:0] x, output [2:0] y);  
    wire [7:0] i;  
    wire [3:1] y_assign;  
    wire [3:1] y_case;  
    encoder83_assign encoder83_assign_1_inst(.I(x), .Y(y_assign));  
    encoder83_case encoder83_case_1_inst(.I(x), .Y(y_case));
    pre_encoder83_case pre_encoder83_case_1(.I(x), .Y(y_case));  
    pre_encoder83_if pre_encoder83_if_1(.I(x), .Y(y_assign)); 
    assign y = y_assign;  
endmodule