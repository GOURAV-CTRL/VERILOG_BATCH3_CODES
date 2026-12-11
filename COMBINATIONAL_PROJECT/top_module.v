`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 09:34:21
// Design Name: 
// Module Name: top_module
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


module top_module(
input [7:0] req,input [3:0] a,b,input [1:0] dest,output [7:0] fn_act,
    output carry,borrow,ovf,zero,err,output [7:0] y0,y1,y2,y3
    );
    
    wire [2:0] op_w;
    wire valid_w;
    
    
    priority_encoder_8_3 pec(req,op_w,valid_w);
    decoder_3_8 dec(op_w,valid_w,fn_act);
    
    wire [3:0] sum_asb;
    wire cout_asb;
    wire [7:0] mux_in_result_asb_8_1;
    wire overflow_flag;
        wire [3:0] grey_out;
    wire [3:0] bin_out;
    
    wire [7:0] mux_in1_8_1;
    wire [7:0] mux_in2_8_1;
    
    adder_subtractor asb(a,b,fn_act[1],sum_asb,cout_asb,overflow_flag);
    
    assign mux_in1_8_1 = {3'b000,cout_asb,sum_asb};
    
    assign mux_in2_8_1 = {4'b0000,sum_asb};
    
    
    
    wire [7:0] mux_in_grey_out;
    
    bin2gray b2g(a,grey_out);
    
    assign mux_in3_grey_out = {4'b0000,grey_out};
    
   wire [7:0] mux_in_bin_out;

    
    gray2bin g2b(a,bin_out);
    
    
    assign mux_in4_bin_out = {4'b0000,bin_out};
    
    wire [3:0] xs3_out;
    wire xs3_invalild;
    
    bcd2xs3 b2xs3(a,xs3_out,xs3_invalild);
    
    wire [7:0] mux_in_xs3_out;
    
    assign mux_in5_xs3_out = {4'b0000,xs3_out};
    
    wire [3:0] bcd_out;
    wire invalid_bcd;
    
    xs32bcd x3bcd(a,bcd_out,invalid_bcd);
    
    wire mux_in6_bcd_out = {4'b0000,bcd_out};
    
    wire [4:0] m21_i1;
    wire [4:0] m21_i2;
    wire [4:0] m21_out;
    
    assign m21_i1 = {cout_asb,sum_asb};
    assign m21_i2 = {1'b0,a};
    
    mux_2_1 m21(m21_i1,m21_i2,fn_act[7],m21_out);
    
    wire [3:0] tens_out_bcd;
    wire [3:0] ones_out_bcd;
    
    bin2bcd b2bcd(m21_out,tens_out_bcd,ones_out_bcd);
    
    wire mux_in7_bcd_out = {tens_out_bcd,ones_out_bcd};
    
    wire [7:0] mux_8_out;
    
    mux_8_1 m81(mux_in1_8_1,mux_in2_8_1,mux_in3_grey_out,mux_in4_bin_out,mux_in5_xs3_out,mux_in6_bcd_out,mux_in7_bcd_out,mux_in7_bcd_out,op_w,mux_8_out);
    
    
    
  
     
    
    flag_logic fg(op_w,valid_w,cout_asb,overflow_flag,xs3_invalild,invalid_bcd,mux_8_out,
                carry,borrow,ovf,zero,err);
                
        demux_1_4 dmx(mux_8_out,dest,valid_w,y0,y1,y2,y3);
endmodule
