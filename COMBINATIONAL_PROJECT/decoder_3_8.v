`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 09:21:20
// Design Name: 
// Module Name: decoder_3_8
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


module decoder_3_8(
    input [2:0] in,input valid_in,output reg [7:0] out_dec
    );
    always@(*)
        begin
        if(valid_in == 1'b1)
            if(in == 3'b000)
                out_dec = 8'b00000001;
            else if(in == 3'b001)
                   out_dec = 8'b00000010;
         
            else if(in == 3'b010)
                out_dec = 8'b00000100;

            else if(in == 3'b011)
                out_dec = 8'b00001000;

            else if(in == 3'b100)
                out_dec = 8'b00010000;

            else if(in == 3'b101)
                out_dec = 8'b00100000;

            else if(in == 3'b110)
                out_dec = 8'b01000000;

            else if(in == 3'b111)
                out_dec = 8'b10000000;
                
          else
            out_dec = 8'b00000000;
            
        end
        endmodule
        
           
