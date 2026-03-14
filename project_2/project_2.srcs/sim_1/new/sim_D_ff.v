`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/28 18:34:38
// Design Name: 
// Module Name: sim_D_ff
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
module sim_D_ff;
    reg D, EN, RST, CLK;
    wire Q, QN;
    D_ff D1 (
        .Q(Q),
        .QN(QN),
        .D(D),
        .EN(EN),
        .RST(RST),
        .CLK(CLK)
    );
    initial begin
        $dumpfile("D_ff_waveform.vcd");
        $dumpvars(0, sim_D_ff);           
        D = 0; 
        EN = 1; 
        RST = 0; 
        CLK = 0;
        #5 CLK = 1; #5 CLK = 0; 
        #10 D = 1; #10 D = 0;
        #10 RST = 1;  #20 RST = 0;
        #10 EN = 0;  #10 D = 1;
        #10 EN = 1;  #10 D = 0;
        $finish;
    end      
endmodule