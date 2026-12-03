
`timescale 1ns/1ps
module tr1um_os_sc_11t__AND2_X1 (input A, B, output Y); assign Y = A & B; endmodule
module tr1um_os_sc_11t__AND3_X1 (input A, B, C, output Y); assign Y = A & B & C; endmodule
module tr1um_os_sc_11t__AND4_X1 (input A, B, C, D, output Y); assign Y = A & B & C & D; endmodule
module tr1um_os_sc_11t__AOI21 (input A1, A2, B, output Y); assign Y = ~((A1 & A2) | B); endmodule
module tr1um_os_sc_11t__AOI22 (input A1, A2, B1, B2, output Y); assign Y = ~((A1 & A2) | (B1 & B2)); endmodule
module tr1um_os_sc_11t__BUFTH (input A, output Y); assign Y = A; endmodule
module tr1um_os_sc_11t__BUF_X1 (input A, output Y); assign Y = A; endmodule
module tr1um_os_sc_11t__BUF_X2 (input A, output Y); assign Y = A; endmodule
module tr1um_os_sc_11t__DEL1 (input A, output Y); assign Y = A; endmodule

module tr1um_os_sc_11t__DFF (input CK, D, output reg Q, output QB);
  assign QB = ~Q;
  always @ (posedge CK)
    Q <= D;
endmodule

module tr1um_os_sc_11t__DFFRB (input CK, D, RSTB, output reg Q, output QB);
  assign QB = ~Q;
  always @ (posedge CK or negedge RSTB)
    if (!RSTB) Q <= 1'b0;
    else Q <= D;
endmodule

module tr1um_os_sc_11t__DFFS (input  CK, input  D, input  SET, output reg Q, output QB);
  assign QB = ~Q;
  always @ (posedge CK or posedge SET)
    if (SET) Q <= 1'b1;
    else Q <= D;
endmodule

module tr1um_os_sc_11t__EDFFRB (input  CK, input  D, input  E, input  RSTB, output reg Q, output QB);
  assign QB = ~Q;
  always @ (posedge CK or negedge RSTB)
    if (!RSTB) Q <= 1'b0;
    else if (E) Q <= D;
endmodule

module tr1um_os_sc_11t__FILL1 (inout VDD, inout VSS); endmodule
module tr1um_os_sc_11t__FILL2 (inout VDD, inout VSS); endmodule
module tr1um_os_sc_11t__FILL3 (inout VDD, inout VSS); endmodule
module tr1um_os_sc_11t__INV_X1 (input A, output Y); assign Y = ~A; endmodule
module tr1um_os_sc_11t__INV_X2 (input A, output Y); assign Y = ~A; endmodule
module tr1um_os_sc_11t__MUX2 (input A, B, S, output Y); assign Y = S ? B : A; endmodule

module tr1um_os_sc_11t__MUXDFFRB (input CK, A, B, S, RSTB, output reg Q, output QB);
  assign QB = ~Q;
  always @ (posedge CK or negedge RSTB)
    if (!RSTB) Q <= 1'b0;
    else Q <= (S ? B : A);
endmodule

module tr1um_os_sc_11t__NAND2 (input A, B, output Y); assign Y = ~(A & B); endmodule
module tr1um_os_sc_11t__NAND3 (input A, B, C, output Y); assign Y = ~(A & B & C); endmodule
module tr1um_os_sc_11t__NAND4 (input A, B, C, D, output Y); assign Y = ~(A & B & C & D); endmodule
module tr1um_os_sc_11t__NOR2 (input A, B, output Y); assign Y = ~(A | B); endmodule
module tr1um_os_sc_11t__NOR3 (input A, B, C, output Y); assign Y = ~(A | B | C); endmodule
module tr1um_os_sc_11t__NOR4 (input A, B, C, D, output Y); assign Y = ~(A | B | C | D); endmodule
module tr1um_os_sc_11t__OAI21 (input A1, A2, B, output Y); assign Y = ~((A1 | A2) & B); endmodule
module tr1um_os_sc_11t__OAI22 (input A1, A2, B1, B2, output Y); assign Y = ~((A1 | A2) & (B1 | B2)); endmodule
module tr1um_os_sc_11t__OR2 (input A, B, output Y); assign Y = A | B; endmodule
module tr1um_os_sc_11t__OR3 (input A, B, C, output Y); assign Y = A | B | C; endmodule
module tr1um_os_sc_11t__OR4 (input A, B, C, D, output Y); assign Y = A | B | C | D; endmodule

module tr1um_os_sc_11t__RSLATCH (input R, input S, output reg Q, output reg QB);
  always @ (*) begin
    if (R && S) begin
      Q  = 1'b0;
      QB = 1'b0;
    end else if (R) begin
      Q  = 1'b0;
      QB = 1'b1;
    end else if (S) begin
      Q  = 1'b1;
      QB = 1'b0;
    end
  end
endmodule

module tr1um_os_sc_11t__TAP2 (inout VDD, inout VSS); endmodule
module tr1um_os_sc_11t__TAP3 (inout VDD, inout VSS); endmodule
module tr1um_os_sc_11t__XOR2 (input A, B, output Y); assign Y = A ^ B; endmodule
module tr1um_os_sc_11t__XNOR2 (input A, B, output Y); assign Y = ~(A ^ B); endmodule
