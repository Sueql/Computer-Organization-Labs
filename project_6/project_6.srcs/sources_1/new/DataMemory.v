`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/26 14:56:46
// Design Name: 
// Module Name: DataMemory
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
module DataMemory(
    input DataMemRW,                // 数据存储器读写控制信号，1为写，0为读
    input [31:0] DAddr,                // 数据存储器地址输入端口
    input [31:0] DataIn,                // 数据存储器数据输入端口
    output reg [31:0] DataOut      // 数据存储器数据输出端口
);

    // 模拟内存，以8位为一字节存储，共64字节
    reg [7:0] memory[0:63];
    // 初始赋值
    integer i;
    initial begin
        for (i = 0; i < 64; i = i + 1)  
            memory[i] <= 0;  // 初始化内存，每个位置为0
    end
    // 读写内存
    always@(DAddr or DataIn) begin
        // 写内存
        if (DataMemRW) begin
            memory[DAddr] <= DataIn[31:24];     // 将数据的高8位写入对应内存位置
            memory[DAddr + 1] <= DataIn[23:16]; // 将数据的次高8位写入对应内存位置的下一个位置
            memory[DAddr + 2] <= DataIn[15:8];  // 将数据的次低8位写入对应内存位置的下两个位置
            memory[DAddr + 3] <= DataIn[7:0];   // 将数据的低8位写入对应内存位置的下三个位置
        end
        // 读内存
        else begin
            DataOut[31:24] <= memory[DAddr];       // 从内存中读取高8位到输出数据
            DataOut[23:16] <= memory[DAddr + 1];   // 从内存中读取次高8位到输出数据的下一个位置
            DataOut[15:8] <= memory[DAddr + 2];    // 从内存中读取次低8位到输出数据的下两个位置
            DataOut[7:0] <= memory[DAddr + 3];     // 从内存中读取低8位到输出数据的下三个位置
        end
    end

endmodule