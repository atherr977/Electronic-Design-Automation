/////////////////////////////////////////////////////////////
// Created by: Synopsys Design Compiler(R)
// Version   : V-2023.12-SP3
// Date      : Mon Oct 12 15:08:45 2026
/////////////////////////////////////////////////////////////


module priority_arbiter_4input ( clk, rst_n, req, grant );
  input [3:0] req;
  output [3:0] grant;
  input clk, rst_n;
  wire   N0, N1, N2, N3, N4, N5, N6;
  wire   [3:1] next_grant;

  \**SEQGEN**  \grant_reg[3]  ( .clear(N0), .preset(1'b0), .next_state(
        next_grant[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        grant[3]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \grant_reg[2]  ( .clear(N0), .preset(1'b0), .next_state(
        next_grant[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        grant[2]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \grant_reg[1]  ( .clear(N0), .preset(1'b0), .next_state(
        next_grant[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        grant[1]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \grant_reg[0]  ( .clear(N0), .preset(1'b0), .next_state(req[0]), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(grant[0]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  GTECH_AND2 C23 ( .A(req[1]), .B(N1), .Z(next_grant[1]) );
  GTECH_NOT I_0 ( .A(req[0]), .Z(N1) );
  GTECH_AND2 C25 ( .A(N2), .B(N3), .Z(next_grant[2]) );
  GTECH_AND2 C26 ( .A(req[2]), .B(N1), .Z(N2) );
  GTECH_NOT I_1 ( .A(req[1]), .Z(N3) );
  GTECH_AND2 C29 ( .A(N5), .B(N6), .Z(next_grant[3]) );
  GTECH_AND2 C30 ( .A(N4), .B(N3), .Z(N5) );
  GTECH_AND2 C31 ( .A(req[3]), .B(N1), .Z(N4) );
  GTECH_NOT I_2 ( .A(req[2]), .Z(N6) );
  GTECH_NOT I_3 ( .A(rst_n), .Z(N0) );
endmodule

