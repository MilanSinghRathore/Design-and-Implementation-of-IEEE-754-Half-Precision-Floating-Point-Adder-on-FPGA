`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.02.2026 15:10:05
// Design Name: 
// Module Name: FPaddition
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


module FPaddition(input [15:0] a,b,
output [15:0] result
    );
    wire sign_a = a[15];
    wire sign_b=b[15];
    wire [10:0]man_a={1'b1, a[9:0]};
    wire [10:0]man_b ={1'b1,b[9:0]};
    wire [4:0] exp_a=a[14:10];
    wire [4:0] exp_b=b[14:10];
    
    
    reg [10:0] man_a_shifted, man_b_shifted;
    reg [4:0] exp_diff, exp_result,exp_temp, exp_final;
    

    
   always @(*)begin 
      if (exp_a> exp_b)begin
      exp_diff = exp_a - exp_b;
      man_a_shifted = man_a;
      man_b_shifted = man_b>>exp_diff;
      exp_result=exp_a;
      end
      else begin 
      exp_diff =exp_b- exp_a;
      man_a_shifted=man_a>>exp_diff;
      man_b_shifted=man_b;
      exp_result=exp_b;
      end 
   
   end
   
   
   reg [11:0] man_sum;
   reg sign_result;
   
   
  always @(*)begin 
   if (sign_a== sign_b) begin
   man_sum= man_a_shifted + man_b_shifted;
   sign_result=sign_a;
    end
    else if (man_a_shifted > man_b_shifted)begin 
    man_sum=man_a_shifted - man_b_shifted;
    sign_result=sign_a;
    end
    else begin 
    man_sum=man_b_shifted - man_a_shifted;
    sign_result=sign_b;
    end
  end
    reg [11:0] temp_man;
    reg [9:0] man_final;
   integer i; 
    always @(*) begin 
    temp_man=man_sum;
    exp_temp=exp_result;
    if (temp_man[11])begin 
    temp_man=temp_man>>1;
    exp_temp=exp_temp+1;
    end
    else begin
    for(i=0;i<11;i=i+1)begin 
    if(temp_man[10]==0 && exp_result>0)begin 
    temp_man=temp_man<<1;
    exp_temp= exp_temp-1;
    end
    end
    end
    
    man_final=temp_man;
    exp_final=exp_temp;
    end
    assign result={sign_result,exp_final,man_final};
endmodule



// MODULE TO Implement Half pricision Floating point number addition into FPGA
module FPAControl(
input [15:0] sw,
input [1:0] pb,
output [15:0] led,
input clk
);
reg [15:0] a_reg=0;
reg [15:0]b_reg=0;
wire [15:0] result_reg;
reg pb0_d, pb1_d;
FPaddition DUT(.a(a_reg),.b(b_reg),.result(result_reg));
 always @(posedge clk) begin 
 pb0_d<=pb[0];
 pb1_d<=pb[1];
 if (pb[0] && !pb0_d)begin
 a_reg<=sw;
 
 end
 if (pb[1] && !pb1_d)begin 
 b_reg<=sw;
 end
end

assign led= result_reg;
endmodule



 