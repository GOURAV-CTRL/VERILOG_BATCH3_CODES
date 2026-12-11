
//   OP map (from the 8:3 priority encoder)
//     3'd0 ADD      A + B             -> CARRY, OVF
//     3'd1 SUB      A - B             -> BORROW, OVF
//     3'd2 BIN2GRAY
//     3'd3 GRAY2BIN
//     3'd4 BCD2XS3  X = A + 3         -> ERR if A > 9
//     3'd5 XS32BCD  D = A - 3         -> ERR if A < 3 or A > 12
//     3'd6 BIN2BCD  BCD(A)
//     3'd7 SUMBCD   BCD(A + B)
//   ZERO is valid for every OP (Y == 0).
//
//   Subtractor convention: A - B = A + ~B + 1 (M = 1, Cin = 1).
//   Cout = 1 means "no borrow", so BORROW = ~Cout during SUB.
// =============================================================================
module flag_logic (
    // control
    input  wire [2:0] op,           // operation code from priority encoder
    input  wire       valid,        // VALID = |REQ

    // status inputs from the datapath
    input  wire       cout,         // carry out of 4-bit adder/subtractor
    input  wire       ovf_in,       // signed overflow (C3 ^ C4) from adder/subtractor
    input  wire       err_bcd2xs3,  // BCD->XS3 converter: A > 9
    input  wire       err_xs32bcd,  // XS3->BCD converter: A < 3 or A > 12
    input  wire [7:0] y,            // selected result from 8:1 MUX

    // flags
    output wire       carry,
    output wire       borrow,
    output wire       ovf,
    output wire       zero,
    output wire       err
);

  
    localparam [2:0] OP_ADD     = 3'd0,
                     OP_SUB     = 3'd1,
                     OP_BIN2GRY = 3'd2,
                     OP_GRY2BIN = 3'd3,
                     OP_BCD2XS3 = 3'd4,
                     OP_XS32BCD = 3'd5,
                     OP_BIN2BCD = 3'd6,
                     OP_SUMBCD  = 3'd7;

 
    wire is_add     = valid & (op == OP_ADD);
    wire is_sub     = valid & (op == OP_SUB);
    wire is_bcd2xs3 = valid & (op == OP_BCD2XS3);
    wire is_xs32bcd = valid & (op == OP_XS32BCD);

    // -------------------------------------------------------------------------
    // Flag equations
    // -------------------------------------------------------------------------
    assign carry  = is_add & cout;                      // unsigned carry on ADD
    assign borrow = is_sub & ~cout;                     // A < B on SUB
    assign ovf    = (is_add | is_sub) & ovf_in;         // signed overflow, ADD/SUB only
    assign zero   = valid & ~(|y);                      // result is all zeros
    assign err    = (is_bcd2xs3 & err_bcd2xs3) |        // invalid BCD input
                    (is_xs32bcd & err_xs32bcd);         // invalid Excess-3 input

endmodule

//module parameter_example#(parameter a_width = 3,b_width = 8,y_width = 8)(input [a_width-1:0] a,input [b_width-1:0]b,output reg [7:0] y);

//   integer i;
//   parameter bound = 8;
//    always@(*)
//        begin
//            for(i = 0;i <bound;i = i+1)
//            y = a + b;
            
//            end
//            endmodule
            
//module parameter_tb;

//parameter a_width = 16;
//parameter b_width = 16;
//parameter y_width = 8;

//reg [a_width - 1 : 0] a;
//reg [b_width - 1 : 0] b;
//wire [y_width - 1 : 0] y;



//parameter_example#(a_width,b_width,y_width) dut(a,b,y);

//endmodule


