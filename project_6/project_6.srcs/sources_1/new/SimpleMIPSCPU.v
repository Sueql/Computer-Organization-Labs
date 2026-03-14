`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/26 13:46:46
// Design Name: 
// Module Name: SimpleMIPSCPU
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
module SimpleMIPSCPU(
    input clk,                                        // 时钟输入
    input rst,                                        // 复位信号输入
    output [5:0] op,                              // 操作码输出
    output [4:0] rs,                                // 源寄存器
    output [4:0] rt,                                // 源寄存器或目标寄存器
    output [4:0] rd,                               // 目标寄存器
    output [15:0] immediate,                 // 立即数
    output [31:0] ReadData1,                // 读取的寄存器数据1
    output [31:0] ReadData2,                // 读取的寄存器数据2
    output [31:0] WriteData,                 // 写入寄存器的数据
    output [31:0] DataOut,                   // 数据存储器的输出数据
    output [31:0] currentAddress,         // 当前指令地址
    output [31:0] result                        // 运算结果
);

    // 临时变量
   wire [3:0] ALUOp;                           // ALU操作控制信号
   wire [31:0] B, newAddress;              // ALU第二个操作数，新的指令地址
   wire [31:0] currentAddress_4, currentAddress_immediate;   // 当前指令地址+4，当前地址+4的立即数
   wire [4:0] WriteReg;                                                         // 写入寄存器的目标寄存器号
   wire zero, ProgramCounterSrc, enable, ALUSrcB, ALUM2Reg, RegWre, InsMemRW, DataMemRW, ExtSel, RegOut;     // 控制信号

    // 控制单元
    ControlUnit cu(op, zero, ProgramCounterSrc, enable, ALUSrcB, ALUM2Reg, RegWre, InsMemRW, DataMemRW, ExtSel, RegOut, ALUOp);

    // 程序计数器
    ProgramCounter pc(clk, rst, enable, newAddress, currentAddress);

    // 指令存储器
    InstructionMemory im(InsMemRW, currentAddress, op, rs, rt, rd, immediate);

    // 寄存器组
    Registers rg(clk, RegWre, rs, rt, WriteReg, WriteData, ReadData1, ReadData2);

    // 运算单元
    ALU alu(ALUOp, ReadData1, B, zero, result);

    // 数据存储器
    DataMemory dmem(DataMemRW, result, ReadData2, DataOut);

    // 计算当前指令地址+4
    assign currentAddress_4 = currentAddress + 4;

    // 计算当前指令地址+4后的立即数
    assign currentAddress_immediate = currentAddress_4 + (extendImmediate << 2);

    // 5选1多路选择器，选择目标寄存器号
    Multiplexer5 m5(RegOut, rd, rt, WriteReg);

    // 32选1多路选择器，选择ALU第二个操作数
    Multiplexer32 NO1m32(ALUSrcB, extendImmediate, ReadData2, B);

    // 32选1多路选择器，选择运算结果或数据存储器输出，用于写回寄存器
    Multiplexer32 NO2m32(ALUM2Reg, DataOut, result, WriteData);

    // 32选1多路选择器，选择新的指令地址
    Multiplexer32 NO3m32(ProgramCounterSrc, currentAddress_immediate, currentAddress_4, newAddress);

endmodule