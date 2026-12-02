/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : V-2023.12-SP3
// Date      : Fri Nov 27 17:20:36 2026
/////////////////////////////////////////////////////////////


module top_cdc ( clkA, rstA_n, clkB, rstB_n, trigger_en, burst_mode, 
        exec_count, producer_pulse_count, cmd_pulse, done_pulse );
  output [7:0] exec_count;
  output [7:0] producer_pulse_count;
  input clkA, rstA_n, clkB, rstB_n, trigger_en, burst_mode;
  output cmd_pulse, done_pulse;
  wire   \U1/n8 , \U1/n7 , \U1/n6 , \U1/n5 , \U1/n4 , \U1/n3 , \U1/n2 ,
         \U1/n1 , \U1/n25 , \U1/n24 , \U1/n23 , \U1/n22 , \U1/n21 , \U1/n20 ,
         \U1/n19 , \U1/n18 , \U1/n17 , \U1/n16 , \U1/n15 , \U1/n14 , \U1/n13 ,
         \U1/n12 , \U1/n11 , \U1/n10 , \U1/N48 , \U1/N47 , \U1/N46 , \U1/N45 ,
         \U1/N44 , \U1/N43 , \U1/N42 , \U1/N41 , \U2/n2 , \U2/n1 , \U2/n5 ,
         \U2/n4 , \U2/n3 , \U2/sync_ff2_d , \U2/sync_ff2 , \U2/sync_ff1 ,
         \U3/n10 , \U3/n9 , \U3/n8 , \U3/n7 , \U3/n6 , \U3/n5 , \U3/n4 ,
         \U3/n3 , \U3/n2 , \U3/n1 , \U3/n27 , \U3/n26 , \U3/n25 , \U3/n24 ,
         \U3/n23 , \U3/n22 , \U3/n21 , \U3/n20 , \U3/n19 , \U3/n18 , \U3/n17 ,
         \U3/n16 , \U3/n15 , \U3/n14 , \U3/n13 , \U3/n12 , \U3/n11 , \U3/N12 ,
         \U3/N11 , \U3/N10 , \U3/N9 , \U3/N8 , \U3/N7 , \U3/N6 ,
         \U3/l_next_state[0] , \U3/done_sync_ff2_d , \U3/done_sync_ff2 ,
         \U3/done_sync_ff1 ;
  wire   [2:0] \U1/p_next_state ;
  wire   [2:0] \U1/p_state ;
  wire   [7:2] \U1/add_78/carry ;
  wire   [2:0] \U2/e_next_state ;
  wire   [2:0] \U2/e_state ;
  wire   [7:2] \U3/add_78/carry ;

  NOR2_X1 \U1/U26  ( .A1(\U1/n13 ), .A2(\U1/n11 ), .ZN(\U1/p_next_state [2])
         );
  AOI22_X1 \U1/U25  ( .A1(burst_mode), .A2(\U1/p_state [1]), .B1(trigger_en), 
        .B2(\U1/n11 ), .ZN(\U1/n15 ) );
  NOR3_X1 \U1/U24  ( .A1(\U1/n15 ), .A2(\U1/p_state [2]), .A3(\U1/p_state [0]), 
        .ZN(\U1/p_next_state [0]) );
  NAND4_X1 \U1/U23  ( .A1(burst_mode), .A2(\U1/p_state [1]), .A3(\U1/n12 ), 
        .A4(\U1/n10 ), .ZN(\U1/n14 ) );
  OAI21_X1 \U1/U22  ( .B1(\U1/p_state [1]), .B2(\U1/n13 ), .A(\U1/n14 ), .ZN(
        \U1/p_next_state [1]) );
  AOI22_X1 \U1/U21  ( .A1(producer_pulse_count[0]), .A2(\U1/n17 ), .B1(
        \U1/N41 ), .B2(cmd_pulse), .ZN(\U1/n24 ) );
  INV_X1 \U1/U20  ( .A(\U1/n24 ), .ZN(\U1/n1 ) );
  AOI22_X1 \U1/U19  ( .A1(producer_pulse_count[1]), .A2(\U1/n17 ), .B1(
        \U1/N42 ), .B2(cmd_pulse), .ZN(\U1/n23 ) );
  INV_X1 \U1/U18  ( .A(\U1/n23 ), .ZN(\U1/n2 ) );
  AOI22_X1 \U1/U17  ( .A1(producer_pulse_count[2]), .A2(\U1/n17 ), .B1(
        \U1/N43 ), .B2(cmd_pulse), .ZN(\U1/n22 ) );
  INV_X1 \U1/U16  ( .A(\U1/n22 ), .ZN(\U1/n3 ) );
  AOI22_X1 \U1/U15  ( .A1(producer_pulse_count[3]), .A2(\U1/n17 ), .B1(
        \U1/N44 ), .B2(cmd_pulse), .ZN(\U1/n21 ) );
  INV_X1 \U1/U14  ( .A(\U1/n21 ), .ZN(\U1/n4 ) );
  AOI22_X1 \U1/U13  ( .A1(producer_pulse_count[4]), .A2(\U1/n17 ), .B1(
        \U1/N45 ), .B2(cmd_pulse), .ZN(\U1/n20 ) );
  INV_X1 \U1/U12  ( .A(\U1/n20 ), .ZN(\U1/n5 ) );
  OAI21_X1 \U1/U11  ( .B1(\U1/p_state [0]), .B2(\U1/n10 ), .A(\U1/n13 ), .ZN(
        \U1/n25 ) );
  NAND2_X1 \U1/U10  ( .A1(\U1/n25 ), .A2(\U1/n11 ), .ZN(\U1/n17 ) );
  AOI22_X1 \U1/U9  ( .A1(producer_pulse_count[5]), .A2(\U1/n17 ), .B1(\U1/N46 ), .B2(cmd_pulse), .ZN(\U1/n19 ) );
  INV_X1 \U1/U8  ( .A(\U1/n19 ), .ZN(\U1/n6 ) );
  AOI22_X1 \U1/U7  ( .A1(producer_pulse_count[6]), .A2(\U1/n17 ), .B1(\U1/N47 ), .B2(cmd_pulse), .ZN(\U1/n18 ) );
  INV_X1 \U1/U6  ( .A(\U1/n18 ), .ZN(\U1/n7 ) );
  AOI22_X1 \U1/U5  ( .A1(producer_pulse_count[7]), .A2(\U1/n17 ), .B1(\U1/N48 ), .B2(cmd_pulse), .ZN(\U1/n16 ) );
  INV_X1 \U1/U4  ( .A(\U1/n16 ), .ZN(\U1/n8 ) );
  INV_X1 \U1/U3  ( .A(\U1/n17 ), .ZN(cmd_pulse) );
  NAND2_X1 \U1/U27  ( .A1(\U1/p_state [0]), .A2(\U1/n10 ), .ZN(\U1/n13 ) );
  DFFR_X1 \U1/producer_pulse_count_reg[7]  ( .D(\U1/n8 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[7]) );
  DFFR_X1 \U1/producer_pulse_count_reg[6]  ( .D(\U1/n7 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[6]) );
  DFFR_X1 \U1/producer_pulse_count_reg[5]  ( .D(\U1/n6 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[5]) );
  DFFR_X1 \U1/producer_pulse_count_reg[4]  ( .D(\U1/n5 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[4]) );
  DFFR_X1 \U1/producer_pulse_count_reg[3]  ( .D(\U1/n4 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[3]) );
  DFFR_X1 \U1/producer_pulse_count_reg[2]  ( .D(\U1/n3 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[2]) );
  DFFR_X1 \U1/producer_pulse_count_reg[1]  ( .D(\U1/n2 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[1]) );
  DFFR_X1 \U1/producer_pulse_count_reg[0]  ( .D(\U1/n1 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[0]) );
  DFFR_X1 \U1/p_state_reg[2]  ( .D(\U1/p_next_state [2]), .CK(clkA), .RN(
        rstA_n), .Q(\U1/p_state [2]), .QN(\U1/n10 ) );
  DFFR_X1 \U1/p_state_reg[1]  ( .D(\U1/p_next_state [1]), .CK(clkA), .RN(
        rstA_n), .Q(\U1/p_state [1]), .QN(\U1/n11 ) );
  DFFR_X1 \U1/p_state_reg[0]  ( .D(\U1/p_next_state [0]), .CK(clkA), .RN(
        rstA_n), .Q(\U1/p_state [0]), .QN(\U1/n12 ) );
  XOR2_X1 \U1/add_78/U2  ( .A(\U1/add_78/carry [7]), .B(
        producer_pulse_count[7]), .Z(\U1/N48 ) );
  INV_X1 \U1/add_78/U1  ( .A(producer_pulse_count[0]), .ZN(\U1/N41 ) );
  HA_X1 \U1/add_78/U1_1_1  ( .A(producer_pulse_count[1]), .B(
        producer_pulse_count[0]), .CO(\U1/add_78/carry [2]), .S(\U1/N42 ) );
  HA_X1 \U1/add_78/U1_1_2  ( .A(producer_pulse_count[2]), .B(
        \U1/add_78/carry [2]), .CO(\U1/add_78/carry [3]), .S(\U1/N43 ) );
  HA_X1 \U1/add_78/U1_1_3  ( .A(producer_pulse_count[3]), .B(
        \U1/add_78/carry [3]), .CO(\U1/add_78/carry [4]), .S(\U1/N44 ) );
  HA_X1 \U1/add_78/U1_1_4  ( .A(producer_pulse_count[4]), .B(
        \U1/add_78/carry [4]), .CO(\U1/add_78/carry [5]), .S(\U1/N45 ) );
  HA_X1 \U1/add_78/U1_1_5  ( .A(producer_pulse_count[5]), .B(
        \U1/add_78/carry [5]), .CO(\U1/add_78/carry [6]), .S(\U1/N46 ) );
  HA_X1 \U1/add_78/U1_1_6  ( .A(producer_pulse_count[6]), .B(
        \U1/add_78/carry [6]), .CO(\U1/add_78/carry [7]), .S(\U1/N47 ) );
  INV_X1 \U2/U10  ( .A(rstB_n), .ZN(\U2/n2 ) );
  AND3_X1 \U2/U9  ( .A1(\U2/e_state [2]), .A2(\U2/n3 ), .A3(\U2/n4 ), .ZN(
        done_pulse) );
  NOR2_X1 \U2/U8  ( .A1(\U2/e_state [2]), .A2(\U2/n3 ), .ZN(
        \U2/e_next_state [2]) );
  INV_X1 \U2/U7  ( .A(\U2/sync_ff2_d ), .ZN(\U2/n1 ) );
  AOI21_X1 \U2/U6  ( .B1(\U2/sync_ff2 ), .B2(\U2/n1 ), .A(\U2/e_state [1]), 
        .ZN(\U2/n5 ) );
  NOR3_X1 \U2/U5  ( .A1(\U2/n5 ), .A2(\U2/e_state [2]), .A3(\U2/e_state [0]), 
        .ZN(\U2/e_next_state [0]) );
  NOR2_X1 \U2/U4  ( .A1(\U2/e_state [2]), .A2(\U2/n4 ), .ZN(
        \U2/e_next_state [1]) );
  XNOR2_X1 \U2/U3  ( .A(\U2/e_state [0]), .B(\U2/e_state [1]), .ZN(\U2/n4 ) );
  NAND2_X1 \U2/U11  ( .A1(\U2/e_state [1]), .A2(\U2/e_state [0]), .ZN(\U2/n3 )
         );
  DFFR_X1 \U2/e_state_reg[2]  ( .D(\U2/e_next_state [2]), .CK(clkB), .RN(
        rstB_n), .Q(\U2/e_state [2]) );
  DFFR_X1 \U2/e_state_reg[1]  ( .D(\U2/e_next_state [1]), .CK(clkB), .RN(
        rstB_n), .Q(\U2/e_state [1]) );
  DFFR_X1 \U2/e_state_reg[0]  ( .D(\U2/e_next_state [0]), .CK(clkB), .RN(
        rstB_n), .Q(\U2/e_state [0]) );
  \**SEQGEN**  \U2/sync_ff2_d_reg  ( .clear(\U2/n2 ), .preset(1'b0), 
        .next_state(\U2/sync_ff2 ), .clocked_on(clkB), .data_in(1'b0), 
        .enable(1'b0), .Q(\U2/sync_ff2_d ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \U2/sync_ff1_reg  ( .clear(\U2/n2 ), .preset(1'b0), 
        .next_state(cmd_pulse), .clocked_on(clkB), .data_in(1'b0), .enable(
        1'b0), .Q(\U2/sync_ff1 ), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \U2/sync_ff2_reg  ( .clear(\U2/n2 ), .preset(1'b0), 
        .next_state(\U2/sync_ff1 ), .clocked_on(clkB), .data_in(1'b0), 
        .enable(1'b0), .Q(\U2/sync_ff2 ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  INV_X1 \U3/U20  ( .A(rstA_n), .ZN(\U3/n10 ) );
  OAI22_X1 \U3/U19  ( .A1(\U3/n18 ), .A2(\U3/n2 ), .B1(\U3/n19 ), .B2(
        exec_count[0]), .ZN(\U3/n27 ) );
  INV_X1 \U3/U18  ( .A(\U3/N6 ), .ZN(\U3/n9 ) );
  OAI22_X1 \U3/U17  ( .A1(\U3/n17 ), .A2(\U3/n2 ), .B1(\U3/n19 ), .B2(\U3/n9 ), 
        .ZN(\U3/n26 ) );
  INV_X1 \U3/U16  ( .A(\U3/done_sync_ff2 ), .ZN(\U3/n1 ) );
  NOR3_X1 \U3/U15  ( .A1(\U3/n1 ), .A2(\U3/done_sync_ff2_d ), .A3(\U3/n2 ), 
        .ZN(\U3/l_next_state[0] ) );
  INV_X1 \U3/U14  ( .A(\U3/N7 ), .ZN(\U3/n8 ) );
  OAI22_X1 \U3/U13  ( .A1(\U3/n16 ), .A2(\U3/n2 ), .B1(\U3/n19 ), .B2(\U3/n8 ), 
        .ZN(\U3/n25 ) );
  INV_X1 \U3/U12  ( .A(\U3/N8 ), .ZN(\U3/n7 ) );
  OAI22_X1 \U3/U11  ( .A1(\U3/n15 ), .A2(\U3/n2 ), .B1(\U3/n19 ), .B2(\U3/n7 ), 
        .ZN(\U3/n24 ) );
  INV_X1 \U3/U10  ( .A(\U3/N9 ), .ZN(\U3/n6 ) );
  OAI22_X1 \U3/U9  ( .A1(\U3/n14 ), .A2(\U3/n2 ), .B1(\U3/n19 ), .B2(\U3/n6 ), 
        .ZN(\U3/n23 ) );
  INV_X1 \U3/U8  ( .A(\U3/N10 ), .ZN(\U3/n5 ) );
  OAI22_X1 \U3/U7  ( .A1(\U3/n13 ), .A2(\U3/n2 ), .B1(\U3/n19 ), .B2(\U3/n5 ), 
        .ZN(\U3/n22 ) );
  INV_X1 \U3/U6  ( .A(\U3/N11 ), .ZN(\U3/n4 ) );
  OAI22_X1 \U3/U5  ( .A1(\U3/n12 ), .A2(\U3/n2 ), .B1(\U3/n19 ), .B2(\U3/n4 ), 
        .ZN(\U3/n21 ) );
  INV_X1 \U3/U4  ( .A(\U3/N12 ), .ZN(\U3/n3 ) );
  OAI22_X1 \U3/U3  ( .A1(\U3/n11 ), .A2(\U3/n2 ), .B1(\U3/n19 ), .B2(\U3/n3 ), 
        .ZN(\U3/n20 ) );
  DFFR_X1 \U3/l_state_reg[0]  ( .D(\U3/l_next_state[0] ), .CK(clkA), .RN(
        rstA_n), .Q(\U3/n2 ), .QN(\U3/n19 ) );
  DFFR_X1 \U3/exec_count_reg[7]  ( .D(\U3/n20 ), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[7]), .QN(\U3/n11 ) );
  DFFR_X1 \U3/exec_count_reg[6]  ( .D(\U3/n21 ), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[6]), .QN(\U3/n12 ) );
  DFFR_X1 \U3/exec_count_reg[5]  ( .D(\U3/n22 ), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[5]), .QN(\U3/n13 ) );
  DFFR_X1 \U3/exec_count_reg[4]  ( .D(\U3/n23 ), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[4]), .QN(\U3/n14 ) );
  DFFR_X1 \U3/exec_count_reg[3]  ( .D(\U3/n24 ), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[3]), .QN(\U3/n15 ) );
  DFFR_X1 \U3/exec_count_reg[2]  ( .D(\U3/n25 ), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[2]), .QN(\U3/n16 ) );
  DFFR_X1 \U3/exec_count_reg[1]  ( .D(\U3/n26 ), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[1]), .QN(\U3/n17 ) );
  DFFR_X1 \U3/exec_count_reg[0]  ( .D(\U3/n27 ), .CK(clkA), .RN(rstA_n), .Q(
        exec_count[0]), .QN(\U3/n18 ) );
  \**SEQGEN**  \U3/done_sync_ff2_d_reg  ( .clear(\U3/n10 ), .preset(1'b0), 
        .next_state(\U3/done_sync_ff2 ), .clocked_on(clkA), .data_in(1'b0), 
        .enable(1'b0), .Q(\U3/done_sync_ff2_d ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \U3/done_sync_ff1_reg  ( .clear(\U3/n10 ), .preset(1'b0), 
        .next_state(done_pulse), .clocked_on(clkA), .data_in(1'b0), .enable(
        1'b0), .Q(\U3/done_sync_ff1 ), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \U3/done_sync_ff2_reg  ( .clear(\U3/n10 ), .preset(1'b0), 
        .next_state(\U3/done_sync_ff1 ), .clocked_on(clkA), .data_in(1'b0), 
        .enable(1'b0), .Q(\U3/done_sync_ff2 ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  XOR2_X1 \U3/add_78/U1  ( .A(\U3/add_78/carry [7]), .B(exec_count[7]), .Z(
        \U3/N12 ) );
  HA_X1 \U3/add_78/U1_1_1  ( .A(exec_count[1]), .B(exec_count[0]), .CO(
        \U3/add_78/carry [2]), .S(\U3/N6 ) );
  HA_X1 \U3/add_78/U1_1_2  ( .A(exec_count[2]), .B(\U3/add_78/carry [2]), .CO(
        \U3/add_78/carry [3]), .S(\U3/N7 ) );
  HA_X1 \U3/add_78/U1_1_3  ( .A(exec_count[3]), .B(\U3/add_78/carry [3]), .CO(
        \U3/add_78/carry [4]), .S(\U3/N8 ) );
  HA_X1 \U3/add_78/U1_1_4  ( .A(exec_count[4]), .B(\U3/add_78/carry [4]), .CO(
        \U3/add_78/carry [5]), .S(\U3/N9 ) );
  HA_X1 \U3/add_78/U1_1_5  ( .A(exec_count[5]), .B(\U3/add_78/carry [5]), .CO(
        \U3/add_78/carry [6]), .S(\U3/N10 ) );
  HA_X1 \U3/add_78/U1_1_6  ( .A(exec_count[6]), .B(\U3/add_78/carry [6]), .CO(
        \U3/add_78/carry [7]), .S(\U3/N11 ) );
endmodule

