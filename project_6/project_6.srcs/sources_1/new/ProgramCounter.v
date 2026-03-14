`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/12/21 01:45:24
// Design Name: 
// Module Name: ProgramCounter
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
module ProgramCounter(
    input clk,                                         // 时钟输入
    input rst,                                         // 复位信号输入
    input enable,                                   // 判断PC是否更改：如果为0，则PC不更改
    input [31:0] newAddress,                  // 新指令地址输入
    output reg[31:0] currentAddress       // 当前指令地址输出
);

    initial begin
        currentAddress <= 0;                   // 初始时将当前指令地址置为0，非阻塞赋值
    end

    always@(posedge clk or posedge rst)
    begin
        if (rst == 1)  currentAddress <= 0;                  // 如果有复位信号，将当前指令地址赋值为0
        else 
        begin
            if (enable)  currentAddress <= newAddress;      // 如果允许更改，并且时钟上升沿到来，将当前指令地址更新为新指令地址
            else  currentAddress <= currentAddress;         // 如果不允许更改，则保持当前指令地址不变
        end
    end
endmodule