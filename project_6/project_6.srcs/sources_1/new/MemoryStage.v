`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/11/26 13:51:50
// Design Name: 
// Module Name: MemoryStage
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
// Data Hazard Handling in Memory Stage (MEM)
module MemoryStage (
    // ... 其他输入输出
    input wire [31:0] alu_result,
    input wire [4:0] rs2,
    input wire [1:0] forward_mem,
    output wire [31:0] mem_data
);
 // 数据冒险解决逻辑
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mem_data <= 0;
        end else begin
            // 使用前推单元的信号进行前推
            mem_data <= (forward_mem == 2'b10) ? alu_result :
                            (forward_mem == 2'b01) ? alu_result :
                            (forward_mem == 2'b00) ? rs2 : 0;
        end
    end
endmodule
