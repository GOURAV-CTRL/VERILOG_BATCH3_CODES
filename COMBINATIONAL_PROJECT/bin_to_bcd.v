module bin2bcd (
  input  wire [4:0] bin,
  output wire [3:0] tens,
  output wire [3:0] ones
);

  wire       gt9;
  wire [5:0] corrected;

  assign gt9       = (bin > 5'd9);
  assign corrected = gt9 ? (bin + 6'd6) : {1'b0, bin};

  assign tens = corrected[5:4];
  assign ones = corrected[3:0];

endmodule