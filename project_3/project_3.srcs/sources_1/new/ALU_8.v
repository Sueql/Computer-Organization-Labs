`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/10/28 17:18:06
// Design Name: 
// Module Name: ALU_8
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
module ALU_8(F, CF, A, B, OP);                 //8功能ALU
    parameter SIZE = 32;                         //运算位数
    output reg [SIZE-1 : 0] F;                     //输出结果
    output CF ;                                        //输出标志位
    input [SIZE-1 : 0] A, B;                        //左、右运算数
    input [3:0] OP;                                   //宽度为4的操作码，用来选择ALU的运算功能
   //功能定义 
    parameter ALU_AND = 4'b0000;        //按位与
    parameter ALU_OR = 4'b0001;          //按位或
    parameter ALU_XOR = 4'b0010;        //按位异或
    parameter ALU_NOR = 4'b0011;       //按位或非
    parameter ALU_ADD = 4'b0100;       //算术加法
    parameter ALU_SUB = 4'b0101;       //算数减法
    parameter ALU_SLT = 4'b0110;        //比较，若A<B,则输出1，否则，输出0
    parameter ALU_SLL = 4'b0111;        //逻辑左移，B逻辑左移A所指定的位数（将B左移A位）
    //中间变量
    wire [7:0] EN;                                 //运算使能信号，用于具体的ALU操作
    wire [SIZE-1:0] Fw, Fa;                     //线网输出F，用于存储ALU的部分运算结果
    //数据流描述
    assign Fa = A&B;                           //按位与
    //组合逻辑块：行为描述
    always@(*) begin
        case(OP)                                                   //根据操作码OP来选择ALU的运算操作
            ALU_AND : begin F <= Fa ; end               //按位与
            ALU_OR : begin F <= A | B ; end             //按位或
            ALU_XOR : begin F <= A^B ; end           //按位异或
            ALU_NOR : begin F <= ~(A | B) ; end      //按位或非
            default : F= Fw;   
        endcase
    end
    //结构化描述
    //3-8编码，生成片选EN信号
    Decoder38 decoder38_1(OP[2:0], EN);
    //算术加法
    ADD add_1(Fw, CF, A, B, EN[4]);
    //算数减法
    SUB sub_1(Fw, CF, A, B, EN[5]);
    //比较，若A<B,则输出1，否则，输出0
    SLT slt_1(Fw, A, B, EN[6]);
    //逻辑左移，B逻辑左移A所指定的位数
    SLL sll_1(Fw, A, B, EN[7]);
endmodule