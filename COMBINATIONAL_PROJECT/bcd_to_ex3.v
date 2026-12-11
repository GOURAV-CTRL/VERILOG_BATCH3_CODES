
`timescale 1ns/1ps

module bcd2xs3 (
  input  wire [3:0] bcd,
  output wire [3:0] xs3,
  output wire       invalid
);
  assign invalid = (bcd > 4'd9);
  assign xs3     = invalid ? 4'b0000 : bcd + 4'd3;
endmodule