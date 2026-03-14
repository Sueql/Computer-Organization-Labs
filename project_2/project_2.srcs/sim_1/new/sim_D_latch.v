`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/28 18:00:53
// Design Name: 
// Module Name: sim_D_latch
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
module sim_D_latch;
    reg D, EN, RST;
    wire Q, QN;
    D_latch D1 (
        .Q(Q),
        .QN(QN),
        .D(D),
        .EN(EN),
        .RST(RST)
    );
        initial begin
            $dumpfile("D_latch_waveform.vcd");
            $dumpvars(0, sim_D_latch);           
            D = 0; 
            EN = 1; 
            RST = 0; 
            #10 D = 1; #10 D = 0;
            #10 RST = 1;  #20 RST = 0;
            #10 EN = 0;  #10 D = 1;
            #10 EN = 1;  #10 D = 0;
            $finish;
        end      
endmodule