`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.02.2026 10:36:46
// Design Name: 
// Module Name: FPadditionTB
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


module FPadditionTB;
reg [15:0] a, b;
wire [15:0] result;

FPaddition FPA(.a(a),.b(b),.result(result));


initial begin 
$dumpvars(0,FPadditionTB);
$dumpfile("FPA.vcd");

//test 1

 a=16'h3c66;//1.1
b=16'h3c66;//1.1

#20 $display("A : %h h =|1.1|      B: %h h =|1.1|   expected : 4066h = |2.2|  result :  %h",a,b,result);
//test2
#20 a=16'b0100010000110011;//4.2

b=16'b0100001000110011;//3.1 

#20 $display("A : %h h =|4.2|      B: %h h =|3.1|   expected : 474ch = |2.2|  result :  %h",a,b,result);
//test 3

#20 a=16'h480c;//8.1
b=16'h3f99;//1.9 


#20 $display("A : %h h =|8.1|      B: %h h =|1.9|   expected : 48ffh = |2.2|  result :  %h",a,b,result);
#10
$finish;
end


  







endmodule
