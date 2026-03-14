`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/26 14:57:37
// Design Name: 
// Module Name: ControlUnit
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
module ControlUnit(
    input [5:0] op,             // 操作码输入
    input zero,                 // ALU的zero输出

    // 控制信号输出
    output reg ProgramCounterSrc,     // 多路选择器控制信号，用于决定新的指令地址来源
    output reg enable,                       // 判断PC是否更改的信号：如果enable为0，PC不更改
    output reg ALUSrcB,                    // ALU的B输入多路选择器控制信号
    output reg ALUM2Reg,                // ALU结果到寄存器写入的多路选择器控制信号
    output reg RegWre,                    // 寄存器文件写使能信号，在时钟上升沿写入
    output reg InsMemRW,               // 指令存储器读写控制信号，1为写，0为读
    output reg DataMemRW,           // 数据存储器读写控制信号，为1写，为0读
    output reg ExtSel,                     // 控制补位，如果为1，进行符号扩展，如果为0，全补0
    output reg RegOut,                  // 寄存器读取多路选择器控制信号
    output reg [3:0] ALUOp             // ALU操作控制
);

// 初始化赋值
initial 
begin
    ExtSel = 0;                            // 初始化补位选择为0
    enable = 1;                          // 初始化PC更改使能为1
    InsMemRW = 1;                   // 初始化指令存储器读写为写入
    RegOut = 1;                         // 初始化寄存器读取多路选择器为1
    RegWre = 0;                        // 初始化寄存器写入使能为0
    ALUOp = 4'b0000;                // 初始化ALU操作码为二进制形式的0000
    ProgramCounterSrc = 0;       // 初始化指令地址来源为0
    ALUSrcB = 0;                       // 初始化ALU的B输入选择为0
    DataMemRW = 0;                // 初始化数据存储器读写为读取
    ALUM2Reg = 0;                   // 初始化ALU结果到寄存器写入多路选择器为0
end

// 组合逻辑：根据操作码生成控制信号
always @(op or zero)
begin  
    case(op) 
         // add
        6'b000000:
        begin   
            enable = 1;                       // 启用PC更改
            ALUSrcB = 0;                    // ALU的B输入选择为0
            ALUM2Reg = 0;                // ALU结果到寄存器写入多路选择器为0
            RegWre = 1;                    // 启用寄存器写入
            InsMemRW = 1;               // 启用指令存储器写入
            DataMemRW = 0;             // 启用数据存储器读取
            ExtSel = 0;                       // 补位选择为0
            ProgramCounterSrc = 0;   // 指令地址来源为0
            RegOut = 1;                    // 寄存器读取多路选择器为1
            ALUOp = 4'b0000;           // ALU操作码
        end
        
        // sub
        6'b000000:
        begin 
            enable = 1;
            ALUSrcB = 0;
            ALUM2Reg = 0;
            RegWre = 1;
            InsMemRW = 1;
            DataMemRW = 0;
            ExtSel = 0;
            ProgramCounterSrc = 0;
            RegOut = 1;
            ALUOp = 4'b0010; 
        end

        // addi
        6'b001000:
        begin   
            enable = 1;
            ALUSrcB = 1;
            ALUM2Reg = 0;
            RegWre = 1;
            InsMemRW = 1;
            DataMemRW = 0;
            ExtSel = 1;
            ProgramCounterSrc = 0;
            RegOut = 0;
            ALUOp = 4'b0000;
        end           

        // lw
        6'b100011:
        begin   
            enable = 1;
            ALUSrcB = 1;
            ALUM2Reg = 1;
            RegWre = 1;
            InsMemRW = 1;
            DataMemRW = 0;
            ExtSel = 1;
            ProgramCounterSrc = 0;
            RegOut = 0;
            ALUOp = 4'b0000;
        end       

        // sw
        6'b101011:
        begin  
            enable = 1;
            ALUSrcB = 1;
            ALUM2Reg = 0;
            RegWre = 0;
            InsMemRW = 1;
            DataMemRW = 1;
            ExtSel = 1;
            ProgramCounterSrc = 0;
            RegOut = 0;
            ALUOp = 4'b0000;
        end

        // beq
        6'b000100:
        begin 
            if (zero) begin
                ProgramCounterSrc = 1;
            end else begin
                ProgramCounterSrc = 0;
            end
            ALUM2Reg = 0;
            enable = 1;
            ALUSrcB = 0;
            RegWre = 0;
            InsMemRW = 1;
            DataMemRW = 0;
            ExtSel = 1;
            RegOut = 0;
            ALUOp = 4'b0000; 
        end
        
        
        // j
        6'b000010:
        begin   
            enable = 1;
            ALUSrcB = 0;
            ALUM2Reg = 0;
            RegWre = 0;
            InsMemRW = 1;
            DataMemRW = 0;
            ExtSel = 0;
            ProgramCounterSrc = 1;
            RegOut = 0;
            ALUOp = 4'b0000;
        end

        // nop
        6'b111111:
        begin   
            enable = 0;
            ALUSrcB = 0;
            ALUM2Reg = 0;
            RegWre = 0;
            InsMemRW = 0;
            DataMemRW = 0;
            ExtSel = 0;
            ProgramCounterSrc = 0;
            RegOut = 0;
            ALUOp = 4'b0000;
        end   
        
    endcase
end

endmodule