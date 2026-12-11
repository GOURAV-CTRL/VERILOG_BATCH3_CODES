module priority_encoder_8_3(input [7:0]req,output reg [2:0] op,output reg valid);
  




always@(*)
    begin
        valid = 1'b1;
        casez(req)
            8'b1zzzzzzz : op = 3'b111;
            8'b01zzzzzz : op = 3'b110;
            8'b001zzzzz : op = 3'b101;
            8'b0001zzzz : op = 3'b100;
            8'b00001zzz : op = 3'b011;
            8'b000001zz : op = 3'b010;
            8'b0000001z : op = 3'b001;
            8'b00000001 : op = 3'b000;
            
            default : begin
                        op = 3'bxxx;
                        valid = 1'b0;
                        end
     endcase
     end                   
            
endmodule
module tb_priority;
  
  reg [7:0] req_tb;
  
  wire [2:0] op;
  wire valid;
  
  priority_encoder_8_3 dut(req_tb,op,valid);
  
  initial
    	begin
          req_tb = 0;
          
        end
  initial
    	begin
          	req_tb = 8'b00000001;
          $monitor("value of op is %b and valid is %b",op,valid);
          
          	#10;
          	req_tb = 8'b10000001;
          	#10;
          	req_tb = 8'bx1000001;
          #10;
          $finish;
          
        end
endmodule
          
          
          