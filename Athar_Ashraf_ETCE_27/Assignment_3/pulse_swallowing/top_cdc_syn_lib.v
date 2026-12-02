/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : V-2023.12-SP3
// Date      : Fri Nov 27 17:20:35 2026
/////////////////////////////////////////////////////////////


module fsm_1_DW01_inc_0_DW01_inc_1 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  HA_X1 U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  HA_X1 U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  HA_X1 U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  HA_X1 U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  HA_X1 U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  HA_X1 U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  INV_X1 U1 ( .A(A[0]), .ZN(SUM[0]) );
  XOR2_X1 U2 ( .A(carry[7]), .B(A[7]), .Z(SUM[7]) );
endmodule


module fsm_1 ( clkA, rstA_n, trigger_en, burst_mode, cmd_pulse, 
        producer_pulse_count );
  output [7:0] producer_pulse_count;
  input clkA, rstA_n, trigger_en, burst_mode;
  output cmd_pulse;
  wire   N41, N42, N43, N44, N45, N46, N47, N48, n10, n11, n12, n13, n14, n15,
         n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n1, n2, n3, n4, n5,
         n6, n7, n8;
  wire   [2:0] p_state;
  wire   [2:0] p_next_state;

  DFFR_X1 \p_state_reg[0]  ( .D(p_next_state[0]), .CK(clkA), .RN(rstA_n), .Q(
        p_state[0]), .QN(n12) );
  DFFR_X1 \p_state_reg[1]  ( .D(p_next_state[1]), .CK(clkA), .RN(rstA_n), .Q(
        p_state[1]), .QN(n11) );
  DFFR_X1 \p_state_reg[2]  ( .D(p_next_state[2]), .CK(clkA), .RN(rstA_n), .Q(
        p_state[2]), .QN(n10) );
  DFFR_X1 \producer_pulse_count_reg[0]  ( .D(n1), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[0]) );
  DFFR_X1 \producer_pulse_count_reg[1]  ( .D(n2), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[1]) );
  DFFR_X1 \producer_pulse_count_reg[2]  ( .D(n3), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[2]) );
  DFFR_X1 \producer_pulse_count_reg[3]  ( .D(n4), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[3]) );
  DFFR_X1 \producer_pulse_count_reg[4]  ( .D(n5), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[4]) );
  DFFR_X1 \producer_pulse_count_reg[5]  ( .D(n6), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[5]) );
  DFFR_X1 \producer_pulse_count_reg[6]  ( .D(n7), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[6]) );
  DFFR_X1 \producer_pulse_count_reg[7]  ( .D(n8), .CK(clkA), .RN(rstA_n), .Q(
        producer_pulse_count[7]) );
  NAND2_X1 U27 ( .A1(p_state[0]), .A2(n10), .ZN(n13) );
  fsm_1_DW01_inc_0_DW01_inc_1 add_78 ( .A(producer_pulse_count), .SUM({N48, 
        N47, N46, N45, N44, N43, N42, N41}) );
  INV_X1 U3 ( .A(n17), .ZN(cmd_pulse) );
  INV_X1 U4 ( .A(n16), .ZN(n8) );
  AOI22_X1 U5 ( .A1(producer_pulse_count[7]), .A2(n17), .B1(N48), .B2(
        cmd_pulse), .ZN(n16) );
  INV_X1 U6 ( .A(n18), .ZN(n7) );
  AOI22_X1 U7 ( .A1(producer_pulse_count[6]), .A2(n17), .B1(N47), .B2(
        cmd_pulse), .ZN(n18) );
  INV_X1 U8 ( .A(n19), .ZN(n6) );
  AOI22_X1 U9 ( .A1(producer_pulse_count[5]), .A2(n17), .B1(N46), .B2(
        cmd_pulse), .ZN(n19) );
  NAND2_X1 U10 ( .A1(n25), .A2(n11), .ZN(n17) );
  OAI21_X1 U11 ( .B1(p_state[0]), .B2(n10), .A(n13), .ZN(n25) );
  INV_X1 U12 ( .A(n20), .ZN(n5) );
  AOI22_X1 U13 ( .A1(producer_pulse_count[4]), .A2(n17), .B1(N45), .B2(
        cmd_pulse), .ZN(n20) );
  INV_X1 U14 ( .A(n21), .ZN(n4) );
  AOI22_X1 U15 ( .A1(producer_pulse_count[3]), .A2(n17), .B1(N44), .B2(
        cmd_pulse), .ZN(n21) );
  INV_X1 U16 ( .A(n22), .ZN(n3) );
  AOI22_X1 U17 ( .A1(producer_pulse_count[2]), .A2(n17), .B1(N43), .B2(
        cmd_pulse), .ZN(n22) );
  INV_X1 U18 ( .A(n23), .ZN(n2) );
  AOI22_X1 U19 ( .A1(producer_pulse_count[1]), .A2(n17), .B1(N42), .B2(
        cmd_pulse), .ZN(n23) );
  INV_X1 U20 ( .A(n24), .ZN(n1) );
  AOI22_X1 U21 ( .A1(producer_pulse_count[0]), .A2(n17), .B1(N41), .B2(
        cmd_pulse), .ZN(n24) );
  OAI21_X1 U22 ( .B1(p_state[1]), .B2(n13), .A(n14), .ZN(p_next_state[1]) );
  NAND4_X1 U23 ( .A1(burst_mode), .A2(p_state[1]), .A3(n12), .A4(n10), .ZN(n14) );
  NOR3_X1 U24 ( .A1(n15), .A2(p_state[2]), .A3(p_state[0]), .ZN(
        p_next_state[0]) );
  AOI22_X1 U25 ( .A1(burst_mode), .A2(p_state[1]), .B1(trigger_en), .B2(n11), 
        .ZN(n15) );
  NOR2_X1 U26 ( .A1(n13), .A2(n11), .ZN(p_next_state[2]) );
endmodule


module fsm_2 ( clkB, rstB_n, cmd_pulse, done_pulse );
  input clkB, rstB_n, cmd_pulse;
  output done_pulse;
  wire   sync_ff1, sync_ff2, sync_ff2_d, n3, n4, n5, n1, n2;
  wire   [2:0] e_state;
  wire   [2:0] e_next_state;

  \**SEQGEN**  sync_ff2_reg ( .clear(n2), .preset(1'b0), .next_state(sync_ff1), 
        .clocked_on(clkB), .data_in(1'b0), .enable(1'b0), .Q(sync_ff2), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  sync_ff1_reg ( .clear(n2), .preset(1'b0), .next_state(cmd_pulse), .clocked_on(clkB), .data_in(1'b0), .enable(1'b0), .Q(sync_ff1), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  sync_ff2_d_reg ( .clear(n2), .preset(1'b0), .next_state(
        sync_ff2), .clocked_on(clkB), .data_in(1'b0), .enable(1'b0), .Q(
        sync_ff2_d), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  DFFR_X1 \e_state_reg[0]  ( .D(e_next_state[0]), .CK(clkB), .RN(rstB_n), .Q(
        e_state[0]) );
  DFFR_X1 \e_state_reg[1]  ( .D(e_next_state[1]), .CK(clkB), .RN(rstB_n), .Q(
        e_state[1]) );
  DFFR_X1 \e_state_reg[2]  ( .D(e_next_state[2]), .CK(clkB), .RN(rstB_n), .Q(
        e_state[2]) );
  NAND2_X1 U11 ( .A1(e_state[1]), .A2(e_state[0]), .ZN(n3) );
  XNOR2_X1 U3 ( .A(e_state[0]), .B(e_state[1]), .ZN(n4) );
  NOR2_X1 U4 ( .A1(e_state[2]), .A2(n4), .ZN(e_next_state[1]) );
  NOR3_X1 U5 ( .A1(n5), .A2(e_state[2]), .A3(e_state[0]), .ZN(e_next_state[0])
         );
  AOI21_X1 U6 ( .B1(sync_ff2), .B2(n1), .A(e_state[1]), .ZN(n5) );
  INV_X1 U7 ( .A(sync_ff2_d), .ZN(n1) );
  NOR2_X1 U8 ( .A1(e_state[2]), .A2(n3), .ZN(e_next_state[2]) );
  AND3_X1 U9 ( .A1(e_state[2]), .A2(n3), .A3(n4), .ZN(done_pulse) );
  INV_X1 U10 ( .A(rstB_n), .ZN(n2) );
endmodule


module fsm_3_DW01_inc_0 ( A, SUM );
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


module fsm_3 ( clkA, rstA_n, done_pulse, exec_count );
  output [7:0] exec_count;
  input clkA, rstA_n, done_pulse;
  wire   done_sync_ff1, done_sync_ff2, done_sync_ff2_d, \l_next_state[0] , N6,
         N7, N8, N9, N10, N11, N12, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n1, n2, n3, n4, n5, n6,
         n7, n8, n9, n10;
  wire   SYNOPSYS_UNCONNECTED__0;

  \**SEQGEN**  done_sync_ff2_reg ( .clear(n10), .preset(1'b0), .next_state(
        done_sync_ff1), .clocked_on(clkA), .data_in(1'b0), .enable(1'b0), .Q(
        done_sync_ff2), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  done_sync_ff1_reg ( .clear(n10), .preset(1'b0), .next_state(
        done_pulse), .clocked_on(clkA), .data_in(1'b0), .enable(1'b0), .Q(
        done_sync_ff1), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  done_sync_ff2_d_reg ( .clear(n10), .preset(1'b0), .next_state(
        done_sync_ff2), .clocked_on(clkA), .data_in(1'b0), .enable(1'b0), .Q(
        done_sync_ff2_d), .synch_clear(1'b0), .synch_preset(1'b0), 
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
  fsm_3_DW01_inc_0 add_78 ( .A(exec_count), .SUM({N12, N11, N10, N9, N8, N7, 
        N6, SYNOPSYS_UNCONNECTED__0}) );
  DFFR_X1 \l_state_reg[0]  ( .D(\l_next_state[0] ), .CK(clkA), .RN(rstA_n), 
        .Q(n2), .QN(n19) );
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
  NOR3_X1 U15 ( .A1(n1), .A2(done_sync_ff2_d), .A3(n2), .ZN(\l_next_state[0] )
         );
  INV_X1 U16 ( .A(done_sync_ff2), .ZN(n1) );
  OAI22_X1 U17 ( .A1(n17), .A2(n2), .B1(n19), .B2(n9), .ZN(n26) );
  INV_X1 U18 ( .A(N6), .ZN(n9) );
  OAI22_X1 U19 ( .A1(n18), .A2(n2), .B1(n19), .B2(exec_count[0]), .ZN(n27) );
  INV_X1 U20 ( .A(rstA_n), .ZN(n10) );
endmodule


module top_cdc ( clkA, rstA_n, clkB, rstB_n, trigger_en, burst_mode, 
        exec_count, producer_pulse_count, cmd_pulse, done_pulse );
  output [7:0] exec_count;
  output [7:0] producer_pulse_count;
  input clkA, rstA_n, clkB, rstB_n, trigger_en, burst_mode;
  output cmd_pulse, done_pulse;


  fsm_1 U1 ( .clkA(clkA), .rstA_n(rstA_n), .trigger_en(trigger_en), 
        .burst_mode(burst_mode), .cmd_pulse(cmd_pulse), .producer_pulse_count(
        producer_pulse_count) );
  fsm_2 U2 ( .clkB(clkB), .rstB_n(rstB_n), .cmd_pulse(cmd_pulse), .done_pulse(
        done_pulse) );
  fsm_3 U3 ( .clkA(clkA), .rstA_n(rstA_n), .done_pulse(done_pulse), 
        .exec_count(exec_count) );
endmodule

