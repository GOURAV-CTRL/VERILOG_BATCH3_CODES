`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 09:28:24
// Design Name: 
// Module Name: demux_1_4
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


module demux_1_4(
    input [7:0]in,input [1:0] sel,input enb,output reg [7:0]y0,y1,y2,y3
    );
    
    always@(*)
        begin
        if(enb)
            case(sel)
                2'b00 : y0 = in;
                2'b01 : y1 = in;
                2'b10 : y2 = in;
                2'b11 : y3 = in;
                
                
                
                endcase
                
                end
                
                
endmodule
