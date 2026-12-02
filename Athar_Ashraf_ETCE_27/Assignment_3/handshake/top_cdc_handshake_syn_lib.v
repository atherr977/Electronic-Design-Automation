/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : V-2023.12-SP3
// Date      : Fri Nov 27 17:10:30 2026
/////////////////////////////////////////////////////////////


module fsm_1_handshake_DW01_inc_0_DW01_inc_1 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  HA_X1 U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  HA_X1 U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  HA_X1 U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  HA_X1 U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  HA_X1 U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  HA_X1 U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  XOR2_X1 U1 ( .A(carry[7]), .B(A[7]), .Z(SUM[7]) );
endmodule


module fsm_1_handshake ( clkA, rstA_n, trigger_en, burst_mode, ack, cmd_req, 
        producer_pulse_count, ack_sync_ff2 );
  output [7:0] producer_pulse_count;
  input clkA, rstA_n, trigger_en, burst_mode, ack;
  output cmd_req, ack_sync_ff2;
  wire   ack_sync_ff1, \p_state[0] , N46, N47, N48, N49, N50, N51, N52, n7,
         n16, n19, n20, n21, n22, n23, n24, n26, n30, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49,
         n50, n52, n53, n54, n55, n56, n1, n2, n3, n4, n5, n6, n8, n9, n10,
         n11, n12, n13, n14, n15, n17;
  wire   [1:0] pending_count;
  wire   SYNOPSYS_UNCONNECTED__0;

  \**SEQGEN**  ack_sync_ff2_reg ( .clear(n1), .preset(1'b0), .next_state(
        ack_sync_ff1), .clocked_on(clkA), .data_in(1'b0), .enable(1'b0), .Q(
        ack_sync_ff2), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  ack_sync_ff1_reg ( .clear(n1), .preset(1'b0), .next_state(ack), 
        .clocked_on(clkA), .data_in(1'b0), .enable(1'b0), .Q(ack_sync_ff1), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  DFFR_X1 cmd_req_reg ( .D(n52), .CK(clkA), .RN(rstA_n), .Q(cmd_req), .QN(n33)
         );
  DFFR_X1 \producer_pulse_count_reg[0]  ( .D(n50), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[0]), .QN(n35) );
  DFFR_X1 \producer_pulse_count_reg[1]  ( .D(n49), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[1]), .QN(n36) );
  DFFR_X1 \producer_pulse_count_reg[2]  ( .D(n48), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[2]), .QN(n37) );
  DFFR_X1 \producer_pulse_count_reg[3]  ( .D(n47), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[3]), .QN(n38) );
  DFFR_X1 \producer_pulse_count_reg[4]  ( .D(n46), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[4]), .QN(n39) );
  DFFR_X1 \producer_pulse_count_reg[5]  ( .D(n45), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[5]), .QN(n40) );
  DFFR_X1 \producer_pulse_count_reg[6]  ( .D(n44), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[6]), .QN(n41) );
  DFFR_X1 \producer_pulse_count_reg[7]  ( .D(n43), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[7]), .QN(n42) );
  XOR2_X1 U22 ( .A(n19), .B(n20), .Z(n53) );
  XOR2_X1 U23 ( .A(n21), .B(n22), .Z(n20) );
  NAND2_X1 U28 ( .A1(n24), .A2(n8), .ZN(n23) );
  NAND2_X1 U35 ( .A1(\p_state[0] ), .A2(n6), .ZN(n31) );
  NAND2_X1 U38 ( .A1(n7), .A2(n32), .ZN(n56) );
  fsm_1_handshake_DW01_inc_0_DW01_inc_1 add_127 ( .A(producer_pulse_count), 
        .SUM({N52, N51, N50, N49, N48, N47, N46, SYNOPSYS_UNCONNECTED__0}) );
  DFFR_X1 \p_state_reg[0]  ( .D(n56), .CK(clkA), .RN(rstA_n), .Q(\p_state[0] ), 
        .QN(n5) );
  DFFR_X1 \p_state_reg[1]  ( .D(n55), .CK(clkA), .RN(rstA_n), .Q(n34), .QN(n6)
         );
  DFFR_X1 \pending_count_reg[0]  ( .D(n54), .CK(clkA), .RN(rstA_n), .Q(
        pending_count[0]) );
  DFFR_X1 \pending_count_reg[1]  ( .D(n53), .CK(clkA), .RN(rstA_n), .Q(
        pending_count[1]) );
  OAI211_X1 U3 ( .C1(pending_count[1]), .C2(pending_count[0]), .A(n6), .B(n5), 
        .ZN(n7) );
  INV_X1 U4 ( .A(n7), .ZN(n4) );
  AND2_X1 U5 ( .A1(n23), .A2(n4), .ZN(n22) );
  XNOR2_X1 U6 ( .A(n4), .B(n23), .ZN(n54) );
  OAI22_X1 U7 ( .A1(n4), .A2(n42), .B1(n7), .B2(n9), .ZN(n43) );
  INV_X1 U8 ( .A(N52), .ZN(n9) );
  OAI22_X1 U9 ( .A1(n4), .A2(n41), .B1(n7), .B2(n10), .ZN(n44) );
  INV_X1 U10 ( .A(N51), .ZN(n10) );
  XNOR2_X1 U11 ( .A(pending_count[1]), .B(n24), .ZN(n19) );
  AND2_X1 U12 ( .A1(trigger_en), .A2(burst_mode), .ZN(n21) );
  OAI22_X1 U13 ( .A1(n4), .A2(n40), .B1(n7), .B2(n11), .ZN(n45) );
  INV_X1 U14 ( .A(N50), .ZN(n11) );
  OAI22_X1 U15 ( .A1(n4), .A2(n39), .B1(n7), .B2(n12), .ZN(n46) );
  INV_X1 U16 ( .A(N49), .ZN(n12) );
  OAI22_X1 U17 ( .A1(n4), .A2(n38), .B1(n7), .B2(n13), .ZN(n47) );
  INV_X1 U18 ( .A(N48), .ZN(n13) );
  OAI22_X1 U19 ( .A1(n4), .A2(n37), .B1(n7), .B2(n14), .ZN(n48) );
  INV_X1 U20 ( .A(N47), .ZN(n14) );
  OAI22_X1 U21 ( .A1(n4), .A2(n36), .B1(n7), .B2(n15), .ZN(n49) );
  INV_X1 U24 ( .A(N46), .ZN(n15) );
  OAI22_X1 U25 ( .A1(n4), .A2(n35), .B1(n7), .B2(producer_pulse_count[0]), 
        .ZN(n50) );
  INV_X1 U26 ( .A(n26), .ZN(n8) );
  AOI21_X1 U27 ( .B1(n17), .B2(trigger_en), .A(pending_count[0]), .ZN(n26) );
  NAND3_X1 U29 ( .A1(pending_count[0]), .A2(n17), .A3(trigger_en), .ZN(n24) );
  OAI22_X1 U30 ( .A1(n2), .A2(n6), .B1(n30), .B2(n31), .ZN(n55) );
  INV_X1 U31 ( .A(n30), .ZN(n2) );
  OAI21_X1 U32 ( .B1(\p_state[0] ), .B2(n3), .A(n32), .ZN(n30) );
  NAND3_X1 U33 ( .A1(n3), .A2(n6), .A3(\p_state[0] ), .ZN(n32) );
  OAI21_X1 U34 ( .B1(n33), .B2(n16), .A(n7), .ZN(n52) );
  NOR3_X1 U36 ( .A1(n5), .A2(n34), .A3(n3), .ZN(n16) );
  INV_X1 U37 ( .A(ack_sync_ff2), .ZN(n3) );
  INV_X1 U39 ( .A(rstA_n), .ZN(n1) );
  INV_X1 U40 ( .A(burst_mode), .ZN(n17) );
endmodule


module fsm_2_handshake ( clkB, rstB_n, cmd_req, ack );
  input clkB, rstB_n, cmd_req;
  output ack;
  wire   req_sync_ff1, req_sync_ff2, n3, n5, n6, n7, n8, n9, n10, n1, n4;
  wire   [2:0] e_state;

  \**SEQGEN**  req_sync_ff2_reg ( .clear(n4), .preset(1'b0), .next_state(
        req_sync_ff1), .clocked_on(clkB), .data_in(1'b0), .enable(1'b0), .Q(
        req_sync_ff2), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  req_sync_ff1_reg ( .clear(n4), .preset(1'b0), .next_state(
        cmd_req), .clocked_on(clkB), .data_in(1'b0), .enable(1'b0), .Q(
        req_sync_ff1), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  DFFR_X1 \e_state_reg[0]  ( .D(n10), .CK(clkB), .RN(rstB_n), .Q(e_state[0])
         );
  DFFR_X1 \e_state_reg[2]  ( .D(n8), .CK(clkB), .RN(rstB_n), .Q(e_state[2]) );
  DFFR_X1 \e_state_reg[1]  ( .D(n9), .CK(clkB), .RN(rstB_n), .Q(e_state[1]), 
        .QN(n3) );
  NAND2_X1 U11 ( .A1(e_state[1]), .A2(e_state[0]), .ZN(n6) );
  INV_X1 U3 ( .A(n5), .ZN(ack) );
  OAI22_X1 U4 ( .A1(n5), .A2(n1), .B1(e_state[2]), .B2(n6), .ZN(n8) );
  XNOR2_X1 U5 ( .A(e_state[0]), .B(e_state[1]), .ZN(n7) );
  NAND3_X1 U6 ( .A1(n7), .A2(n6), .A3(e_state[2]), .ZN(n5) );
  NOR2_X1 U7 ( .A1(e_state[2]), .A2(n7), .ZN(n9) );
  AOI211_X1 U8 ( .C1(n3), .C2(n1), .A(e_state[2]), .B(e_state[0]), .ZN(n10) );
  INV_X1 U9 ( .A(req_sync_ff2), .ZN(n1) );
  INV_X1 U10 ( .A(rstB_n), .ZN(n4) );
endmodule


module fsm_3_handshake_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  HA_X1 U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  HA_X1 U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  HA_X1 U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  HA_X1 U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  HA_X1 U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  HA_X1 U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  XOR2_X1 U1 ( .A(carry[7]), .B(A[7]), .Z(SUM[7]) );
endmodule


module fsm_3_handshake ( clkA, rstA_n, ack_sync_ff2, exec_count );
  output [7:0] exec_count;
  input clkA, rstA_n, ack_sync_ff2;
  wire   ack_sync_ff2_d, l_next_state, N6, N7, N8, N9, N10, N11, N12, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10;
  wire   SYNOPSYS_UNCONNECTED__0;

  \**SEQGEN**  ack_sync_ff2_d_reg ( .clear(n1), .preset(1'b0), .next_state(
        ack_sync_ff2), .clocked_on(clkA), .data_in(1'b0), .enable(1'b0), .Q(
        ack_sync_ff2_d), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  DFFR_X1 \exec_count_reg[0]  ( .D(n27), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[0]), .QN(n18) );
  DFFR_X1 \exec_count_reg[1]  ( .D(n26), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[1]), .QN(n17) );
  DFFR_X1 \exec_count_reg[2]  ( .D(n25), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[2]), .QN(n16) );
  DFFR_X1 \exec_count_reg[3]  ( .D(n24), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[3]), .QN(n15) );
  DFFR_X1 \exec_count_reg[4]  ( .D(n23), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[4]), .QN(n14) );
  DFFR_X1 \exec_count_reg[5]  ( .D(n22), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[5]), .QN(n13) );
  DFFR_X1 \exec_count_reg[6]  ( .D(n21), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[6]), .QN(n12) );
  DFFR_X1 \exec_count_reg[7]  ( .D(n20), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[7]), .QN(n11) );
  fsm_3_handshake_DW01_inc_0 add_76 ( .A(exec_count), .SUM({N12, N11, N10, N9, 
        N8, N7, N6, SYNOPSYS_UNCONNECTED__0}) );
  DFFR_X1 l_state_reg ( .D(l_next_state), .CK(clkA), .RN(rstA_n), .Q(n2), .QN(
        n19) );
  OAI22_X1 U3 ( .A1(n11), .A2(n2), .B1(n19), .B2(n3), .ZN(n20) );
  INV_X1 U4 ( .A(N12), .ZN(n3) );
  OAI22_X1 U5 ( .A1(n12), .A2(n2), .B1(n19), .B2(n4), .ZN(n21) );
  INV_X1 U6 ( .A(N11), .ZN(n4) );
  OAI22_X1 U7 ( .A1(n13), .A2(n2), .B1(n19), .B2(n5), .ZN(n22) );
  INV_X1 U8 ( .A(N10), .ZN(n5) );
  OAI22_X1 U9 ( .A1(n14), .A2(n2), .B1(n19), .B2(n6), .ZN(n23) );
  INV_X1 U10 ( .A(N9), .ZN(n6) );
  OAI22_X1 U11 ( .A1(n15), .A2(n2), .B1(n19), .B2(n7), .ZN(n24) );
  INV_X1 U12 ( .A(N8), .ZN(n7) );
  OAI22_X1 U13 ( .A1(n16), .A2(n2), .B1(n19), .B2(n8), .ZN(n25) );
  INV_X1 U14 ( .A(N7), .ZN(n8) );
  NOR3_X1 U15 ( .A1(n10), .A2(ack_sync_ff2_d), .A3(n2), .ZN(l_next_state) );
  INV_X1 U16 ( .A(ack_sync_ff2), .ZN(n10) );
  OAI22_X1 U17 ( .A1(n17), .A2(n2), .B1(n19), .B2(n9), .ZN(n26) );
  INV_X1 U18 ( .A(N6), .ZN(n9) );
  OAI22_X1 U19 ( .A1(n18), .A2(n2), .B1(n19), .B2(exec_count[0]), .ZN(n27) );
  INV_X1 U20 ( .A(rstA_n), .ZN(n1) );
endmodule


module top_cdc_handshake ( clkA, rstA_n, clkB, rstB_n, trigger_en, burst_mode, 
        exec_count, producer_pulse_count );
  output [7:0] exec_count;
  output [7:0] producer_pulse_count;
  input clkA, rstA_n, clkB, rstB_n, trigger_en, burst_mode;
  wire   ack, cmd_req, ack_sync_ff2;

  fsm_1_handshake U1 ( .clkA(clkA), .rstA_n(rstA_n), .trigger_en(trigger_en), 
        .burst_mode(burst_mode), .ack(ack), .cmd_req(cmd_req), 
        .producer_pulse_count(producer_pulse_count), .ack_sync_ff2(
        ack_sync_ff2) );
  fsm_2_handshake U2 ( .clkB(clkB), .rstB_n(rstB_n), .cmd_req(cmd_req), .ack(
        ack) );
  fsm_3_handshake U3 ( .clkA(clkA), .rstA_n(rstA_n), .ack_sync_ff2(
        ack_sync_ff2), .exec_count(exec_count) );
endmodule

