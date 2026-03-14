`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/26 13:53:30
// Design Name: 
// Module Name: SuperscalarUnit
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
// 超标量单元
module SuperscalarUnit (
    input wire [5:0] opcode1, opcode2,
    input wire [4:0] rs1, rt1, rd1,
                    rs2, rt2, rd2,
    input wire [31:0] rs_data1, rt_data1,
                    rs_data2, rt_data2,
    output wire [31:0] dout1, dout2,
    output wire [4:0] vld1, vld2
);
    // 整数单元1
    IntegerUnit integer_unit1 (
        // ... 其他输入接口
        .opcode(opcode1),
        .rs(rs1),
        .rt(rt1),
        .rd(rd1),
        .rs_data(rs_data1),
        .rt_data(rt_data1),
        .alu_result(dout1),
        .vld(vld1)
    );
// 整数单元2
        IntegerUnit integer_unit2 (
            // ... 其他输入接口
            .opcode(opcode2),
            .rs(rs2),
            .rt(rt2),
            .rd(rd2),
            .rs_data(rs_data2),
            .rt_data(rt_data2),
            .alu_result(dout2),
            .vld(vld2)
        );
    
        // 超标量单元控制逻辑
        // 在这里实现控制逻辑，例如决定发射哪个整数单元的指令
        // 输出到 integer_unit1 和 integer_unit2 的控制接口
    endmodule

