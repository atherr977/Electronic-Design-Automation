/////////////////////////////////////////////////////////////
// Created by: Synopsys Design Compiler(R)
// Version   : V-2023.12-SP3
// Date      : Mon Oct 12 16:21:07 2026
/////////////////////////////////////////////////////////////


module reg_controller_8bit ( clk, rst_n, din, freeze, swap, A, B );
  input [7:0] din;
  output [7:0] A;
  output [7:0] B;
  input clk, rst_n, freeze, swap;
  wire   N0, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12;

  \**SEQGEN**  \B_reg[7]  ( .clear(N2), .preset(1'b0), .next_state(A[7]), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(B[7]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \B_reg[6]  ( .clear(N2), .preset(1'b0), .next_state(A[6]), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(B[6]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \B_reg[5]  ( .clear(N2), .preset(1'b0), .next_state(A[5]), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(B[5]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \B_reg[4]  ( .clear(N2), .preset(1'b0), .next_state(A[4]), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(B[4]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \B_reg[3]  ( .clear(N2), .preset(1'b0), .next_state(A[3]), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(B[3]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \B_reg[2]  ( .clear(N2), .preset(1'b0), .next_state(A[2]), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(B[2]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \B_reg[1]  ( .clear(N2), .preset(1'b0), .next_state(A[1]), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(B[1]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \B_reg[0]  ( .clear(N2), .preset(1'b0), .next_state(A[0]), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(B[0]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \A_reg[7]  ( .clear(N2), .preset(1'b0), .next_state(N11), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(A[7]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \A_reg[6]  ( .clear(N2), .preset(1'b0), .next_state(N10), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(A[6]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \A_reg[5]  ( .clear(N2), .preset(1'b0), .next_state(N9), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(A[5]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \A_reg[4]  ( .clear(N2), .preset(1'b0), .next_state(N8), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(A[4]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \A_reg[3]  ( .clear(N2), .preset(1'b0), .next_state(N7), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(A[3]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \A_reg[2]  ( .clear(N2), .preset(1'b0), .next_state(N6), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(A[2]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \A_reg[1]  ( .clear(N2), .preset(1'b0), .next_state(N5), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(A[1]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  \**SEQGEN**  \A_reg[0]  ( .clear(N2), .preset(1'b0), .next_state(N4), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(A[0]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N12) );
  GTECH_NOT I_0 ( .A(swap), .Z(N3) );
  SELECT_OP C95 ( .DATA1(B), .DATA2(din), .CONTROL1(N0), .CONTROL2(N1), .Z({
        N11, N10, N9, N8, N7, N6, N5, N4}) );
  GTECH_BUF B_0 ( .A(swap), .Z(N0) );
  GTECH_BUF B_1 ( .A(N3), .Z(N1) );
  GTECH_NOT I_1 ( .A(rst_n), .Z(N2) );
  GTECH_NOT I_2 ( .A(freeze), .Z(N12) );
endmodule

