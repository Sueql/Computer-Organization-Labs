`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/22 15:13:52
// Design Name: 
// Module Name: sim_multi_input_gate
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
module sim_multi_input_gate;
    reg a, b, c, d, e;
    wire x;
    
    initial begin
        a = 0 ; b = 0 ; c = 0 ; d = 0 ; e = 0 ;
        #10  a = 0 ; b = 0 ; c = 0 ; d = 0 ; e = 0 ;
        #10  a = 0 ; b = 0 ; c = 0 ; d = 0 ; e = 1 ;
        #10  a = 0 ; b = 0 ; c = 0 ; d = 1 ; e = 0 ;
        #10  a = 0 ; b = 0 ; c = 0 ; d = 1 ; e = 1 ;
        #10  a = 0 ; b = 0 ; c = 1 ; d = 0 ; e = 0 ;
        #10  a = 0 ; b = 0 ; c = 1 ; d = 0 ; e = 1 ;
        #10  a = 0 ; b = 0 ; c = 1 ; d = 1 ; e = 0 ;
        #10  a = 0 ; b = 0 ; c = 1 ; d = 1 ; e = 1 ;
        #10  a = 0 ; b = 1 ; c = 0 ; d = 0 ; e = 0 ;
        #10  a = 0 ; b = 1 ; c = 0 ; d = 0 ; e = 1 ;
        #10  a = 0 ; b = 1 ; c = 0 ; d = 1 ; e = 0 ;
        #10  a = 0 ; b = 1 ; c = 0 ; d = 1 ; e = 1 ;
        #10  a = 0 ; b = 1 ; c = 1 ; d = 0 ; e = 0 ;
        #10  a = 0 ; b = 1 ; c = 1 ; d = 0 ; e = 1 ;
        #10  a = 0 ; b = 1 ; c = 1 ; d = 1 ; e = 0 ;
        #10  a = 0 ; b = 1 ; c = 1 ; d = 1 ; e = 1 ;
        #10  a = 1 ; b = 0 ; c = 0 ; d = 0 ; e = 0 ;
        #10  a = 1 ; b = 0 ; c = 0 ; d = 0 ; e = 1 ;
        #10  a = 1 ; b = 0 ; c = 0 ; d = 1 ; e = 0 ;
        #10  a = 1 ; b = 0 ; c = 0 ; d = 1 ; e = 1 ;
        #10  a = 1 ; b = 0 ; c = 1 ; d = 0 ; e = 0 ;
        #10  a = 1 ; b = 0 ; c = 1 ; d = 0 ; e = 1 ;
        #10  a = 1 ; b = 0 ; c = 1 ; d = 1 ; e = 0 ;
        #10  a = 1 ; b = 0 ; c = 1 ; d = 1 ; e = 1 ;
        #10  a = 1 ; b = 1 ; c = 0 ; d = 0 ; e = 0 ;
        #10  a = 1 ; b = 1 ; c = 0 ; d = 0 ; e = 1 ;
        #10  a = 1 ; b = 1 ; c = 0 ; d = 1 ; e = 0 ;
        #10  a = 1 ; b = 1 ; c = 0 ; d = 1 ; e = 1 ;
        #10  a = 1 ; b = 1 ; c = 1 ; d = 0 ; e = 0 ;
        #10  a = 1 ; b = 1 ; c = 1 ; d = 0 ; e = 1 ;
        #10  a = 1 ; b = 1 ; c = 1 ; d = 1 ; e = 0 ;
        #10  a = 1 ; b = 1 ; c = 1 ; d = 1 ; e = 1 ;
    end
    
    multi_input_gate uut (.a(a), .b(b),.c(c),.d(d),.e(e),.x(x));

endmodule