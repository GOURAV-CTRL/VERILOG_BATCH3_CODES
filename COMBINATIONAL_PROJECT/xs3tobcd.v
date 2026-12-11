
`timescale 1ns/1ps

module xs32bcd (
  input  wire [3:0] xs3,
  output wire [3:0] bcd,
  output wire       invalid
);
  assign invalid = (xs3 < 4'd3) || (xs3 > 4'd12);
  assign bcd     = invalid ? 4'b0000 : xs3 - 4'd3;
endmodule