

module full_adder (
  input  wire a,
  input  wire b,
  input  wire cin,
  output wire sum,
  output wire cout
);
  assign sum  = a ^ b ^ cin;
  assign cout = (a & b) | (b & cin) | (a & cin);
endmodule


module adder_subtractor (
  input  wire [3:0] a,
  input  wire [3:0] b,
  input  wire       mode,       // 0 = add, 1 = subtract 
  output wire [3:0] result,
  output wire       carry_out,
  output wire       overflow
);
  wire [3:0] b_x;               // b after the XOR with mode
  wire [4:0] c;                 // ripple carries, c[0] = carry-in

  assign b_x  = b ^ {4{mode}};  // invert b when subtracting
  assign c[0] = mode;           // +1 when subtracting

  // ripple-carry adder built from 4 full adders
  full_adder fa0 (.a(a[0]), .b(b_x[0]), .cin(c[0]), .sum(result[0]), .cout(c[1]));
  full_adder fa1 (.a(a[1]), .b(b_x[1]), .cin(c[1]), .sum(result[1]), .cout(c[2]));
  full_adder fa2 (.a(a[2]), .b(b_x[2]), .cin(c[2]), .sum(result[2]), .cout(c[3]));
  full_adder fa3 (.a(a[3]), .b(b_x[3]), .cin(c[3]), .sum(result[3]), .cout(c[4]));

  assign carry_out = c[4];
  assign overflow  = c[4] ^ c[3];   //Overflow occurs when the carry entering the sign bit is different from the carry leaving the sign bit.
endmodule