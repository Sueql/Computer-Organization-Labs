`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/26 13:49:11
// Design Name: 
// Module Name: MultiCycleMIPSCPU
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
module MultiCycleMIPSCPU(
    input wire clk,    // 时钟
    input wire rst,    // 复位
    input wire [31:0] instruction,  // 输入指令
    output reg [31:0] result  // 输出结果
);
// 寄存器文件
reg [31:0] registers [0:31];
// 控制信号
reg RegWrite, MemtoReg, MemWrite, ALUSrc, Branch, Jump, Zero;
reg [1:0] ALUOp;
reg [5:0] opcode;
reg [4:0] rs, rt, rd;

// 立即数
wire [31:0] immediate;

// ALU结果
wire [31:0] alu_result;

// 内存
reg [31:0] memory [0:1023];

// 程序计数器
reg [31:0] pc;

// 时序控制
reg [2:0] state;
// 同步复位
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // 复位时初始化
        registers <= 32'b0;
        pc <= 32'b0;
        state <= 3'b000;
    end
end

// 立即数生成
assign immediate = instruction[15:0];
// 控制信号生成
always @* begin
    // 从指令中提取字段
    opcode = instruction[31:26];
    rs = instruction[25:21];
    rt = instruction[20:16];
    rd = instruction[15:11];

    // 生成控制信号
    {RegWrite, MemtoReg, MemWrite, ALUSrc, Branch, Jump, ALUOp} = ControlUnit(opcode, state);

    // 输出结果
    result <= MemtoReg ? result : alu_result;
end
// ALU模块
ALU alu (
    .A(registers[rs]),
    .B(ALUSrc ? immediate : registers[rt]),
    .Op(ALUOp),
    .Result(alu_result),
    .Zero(Zero)
);
// 数据存储单元
DataMemory dmem (
    .address(alu_result),
    .write_data(registers[rt]),
    .mem_read(MemWrite),
    .mem_write(MemWrite),
    .read_data(result)
);


// 程序计数器逻辑
always @(posedge clk) begin
    if (state == 3'b000) begin
        // 状态0时，根据跳转指令更新PC
        pc <= Jump ? {instruction[31:6], 2'b00} : pc + 4;
    end
end
// 控制单元
function [6:0] ControlUnit;
    input [5:0] opcode;
    input [2:0] state;
    begin
        case (state)
            3'b000: // IF
                {RegWrite, MemtoReg, MemWrite, ALUSrc, Branch, Jump, ALUOp} = 7'b0000000;
             3'b001: // ID
                {RegWrite, MemtoReg, MemWrite, ALUSrc, Branch, Jump, ALUOp} =
                    opcode == 6'b000000 ? 7'b1000000 : // R-type
                    opcode == 6'b001000 ? 7'b0100000 : // addi
                    opcode == 6'b100011 ? 7'b0100010 : // lw
                    opcode == 6'b101011 ? 7'b1000010 : // sw
                    opcode == 6'b000100 ? 7'b0010000 : // beq
                    opcode == 6'b000010 ? 7'b0000010 : // j
                    7'b0000000; // nop

3'b010: // EX
                {RegWrite, MemtoReg, MemWrite, ALUSrc, Branch, Jump, ALUOp} =
                    opcode == 6'b000000 ? 7'b1000000 : // R-type
                    opcode == 6'b001000 ? 7'b0100000 : // addi
                    opcode == 6'b100011 ? 7'b0100010 : // lw
                    opcode == 6'b101011 ? 7'b1000010 : // sw
                    opcode == 6'b000100 ? 7'b0010000 : // beq
                    opcode == 6'b000010 ? 7'b0000010 : // j
                    7'b0000000; // nop
 3'b100: // MEM
                {RegWrite, MemtoReg, MemWrite, ALUSrc, Branch, Jump, ALUOp} =
                    opcode == 6'b100
                    opcode == 6'b100011 ? 7'b0100010 : // lw
                    opcode == 6'b101011 ? 7'b1000010 : // sw
                    opcode == 6'b000100 ? 7'b0010000 : // beq
                    opcode == 6'b000010 ? 7'b0000010 : // j
                    7'b0000000; // nop

3'b110: // WB
                {RegWrite, MemtoReg, MemWrite, ALUSrc, Branch, Jump, ALUOp} =
                    opcode == 6'b000000 ? 7'b1000000 : // R-type
                    opcode == 6'b001000 ? 7'b0100000 : // addi
                    opcode == 6'b100011 ? 7'b0100010 : // lw
                    opcode == 6'b101011 ? 7'b1000010 : // sw
                    opcode == 6'b000100 ? 7'b0010000 : // beq
                    opcode == 6'b000010 ? 7'b0000010 : // j
                    7'b0000000; // nop
            default:
                {RegWrite, MemtoReg, MemWrite, ALUSrc, Branch, Jump, ALUOp} = 7'b0000000;
        endcase
    end
endfunction

endmodule
