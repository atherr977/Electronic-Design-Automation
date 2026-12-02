/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : V-2023.12-SP3
// Date      : Fri Nov 27 17:10:30 2026
/////////////////////////////////////////////////////////////


module top_cdc_handshake ( clkA, rstA_n, clkB, rstB_n, trigger_en, burst_mode, 
        exec_count, producer_pulse_count );
  output [7:0] exec_count;
  output [7:0] producer_pulse_count;
  input clkA, rstA_n, clkB, rstB_n, trigger_en, burst_mode;
  wire   ack, cmd_req, ack_sync_ff2, \U1/n17 , \U1/n15 , \U1/n14 , \U1/n13 ,
         \U1/n12 , \U1/n11 , \U1/n10 , \U1/n9 , \U1/n8 , \U1/n6 , \U1/n5 ,
         \U1/n4 , \U1/n3 , \U1/n2 , \U1/n1 , \U1/n56 , \U1/n55 , \U1/n54 ,
         \U1/n53 , \U1/n52 , \U1/n50 , \U1/n49 , \U1/n48 , \U1/n47 , \U1/n46 ,
         \U1/n45 , \U1/n44 , \U1/n43 , \U1/n42 , \U1/n41 , \U1/n40 , \U1/n39 ,
         \U1/n38 , \U1/n37 , \U1/n36 , \U1/n35 , \U1/n34 , \U1/n33 , \U1/n32 ,
         \U1/n31 , \U1/n30 , \U1/n26 , \U1/n24 , \U1/n23 , \U1/n22 , \U1/n21 ,
         \U1/n20 , \U1/n19 , \U1/n16 , \U1/n7 , \U1/N52 , \U1/N51 , \U1/N50 ,
         \U1/N49 , \U1/N48 , \U1/N47 , \U1/N46 , \U1/p_state[0] ,
         \U1/ack_sync_ff1 , \U2/n4 , \U2/n1 , \U2/n10 , \U2/n9 , \U2/n8 ,
         \U2/n7 , \U2/n6 , \U2/n5 , \U2/n3 , \U2/req_sync_ff2 ,
         \U2/req_sync_ff1 , \U3/n10 , \U3/n9 , \U3/n8 , \U3/n7 , \U3/n6 ,
         \U3/n5 , \U3/n4 , \U3/n3 , \U3/n2 , \U3/n1 , \U3/n27 , \U3/n26 ,
         \U3/n25 , \U3/n24 , \U3/n23 , \U3/n22 , \U3/n21 , \U3/n20 , \U3/n19 ,
         \U3/n18 , \U3/n17 , \U3/n16 , \U3/n15 , \U3/n14 , \U3/n13 , \U3/n12 ,
         \U3/n11 , \U3/N12 , \U3/N11 , \U3/N10 , \U3/N9 , \U3/N8 , \U3/N7 ,
         \U3/N6 , \U3/l_next_state , \U3/ack_sync_ff2_d ;
  wire   [1:0] \U1/pending_count ;
  wire   [7:2] \U1/add_127/carry ;
  wire   [2:0] \U2/e_state ;
  wire   [7:2] \U3/add_76/carry ;

  INV_X1 \U1/U40  ( .A(burst_mode), .ZN(\U1/n17 ) );
  INV_X1 \U1/U39  ( .A(rstA_n), .ZN(\U1/n1 ) );
  INV_X1 \U1/U37  ( .A(ack_sync_ff2), .ZN(\U1/n3 ) );
  NOR3_X1 \U1/U36  ( .A1(\U1/n5 ), .A2(\U1/n34 ), .A3(\U1/n3 ), .ZN(\U1/n16 )
         );
  OAI21_X1 \U1/U34  ( .B1(\U1/n33 ), .B2(\U1/n16 ), .A(\U1/n7 ), .ZN(\U1/n52 )
         );
  NAND3_X1 \U1/U33  ( .A1(\U1/n3 ), .A2(\U1/n6 ), .A3(\U1/p_state[0] ), .ZN(
        \U1/n32 ) );
  OAI21_X1 \U1/U32  ( .B1(\U1/p_state[0] ), .B2(\U1/n3 ), .A(\U1/n32 ), .ZN(
        \U1/n30 ) );
  INV_X1 \U1/U31  ( .A(\U1/n30 ), .ZN(\U1/n2 ) );
  OAI22_X1 \U1/U30  ( .A1(\U1/n2 ), .A2(\U1/n6 ), .B1(\U1/n30 ), .B2(\U1/n31 ), 
        .ZN(\U1/n55 ) );
  NAND3_X1 \U1/U29  ( .A1(\U1/pending_count [0]), .A2(\U1/n17 ), .A3(
        trigger_en), .ZN(\U1/n24 ) );
  AOI21_X1 \U1/U27  ( .B1(\U1/n17 ), .B2(trigger_en), .A(\U1/pending_count [0]), .ZN(\U1/n26 ) );
  INV_X1 \U1/U26  ( .A(\U1/n26 ), .ZN(\U1/n8 ) );
  OAI22_X1 \U1/U25  ( .A1(\U1/n4 ), .A2(\U1/n35 ), .B1(\U1/n7 ), .B2(
        producer_pulse_count[0]), .ZN(\U1/n50 ) );
  INV_X1 \U1/U24  ( .A(\U1/N46 ), .ZN(\U1/n15 ) );
  OAI22_X1 \U1/U21  ( .A1(\U1/n4 ), .A2(\U1/n36 ), .B1(\U1/n7 ), .B2(\U1/n15 ), 
        .ZN(\U1/n49 ) );
  INV_X1 \U1/U20  ( .A(\U1/N47 ), .ZN(\U1/n14 ) );
  OAI22_X1 \U1/U19  ( .A1(\U1/n4 ), .A2(\U1/n37 ), .B1(\U1/n7 ), .B2(\U1/n14 ), 
        .ZN(\U1/n48 ) );
  INV_X1 \U1/U18  ( .A(\U1/N48 ), .ZN(\U1/n13 ) );
  OAI22_X1 \U1/U17  ( .A1(\U1/n4 ), .A2(\U1/n38 ), .B1(\U1/n7 ), .B2(\U1/n13 ), 
        .ZN(\U1/n47 ) );
  INV_X1 \U1/U16  ( .A(\U1/N49 ), .ZN(\U1/n12 ) );
  OAI22_X1 \U1/U15  ( .A1(\U1/n4 ), .A2(\U1/n39 ), .B1(\U1/n7 ), .B2(\U1/n12 ), 
        .ZN(\U1/n46 ) );
  INV_X1 \U1/U14  ( .A(\U1/N50 ), .ZN(\U1/n11 ) );
  OAI22_X1 \U1/U13  ( .A1(\U1/n4 ), .A2(\U1/n40 ), .B1(\U1/n7 ), .B2(\U1/n11 ), 
        .ZN(\U1/n45 ) );
  AND2_X1 \U1/U12  ( .A1(trigger_en), .A2(burst_mode), .ZN(\U1/n21 ) );
  XNOR2_X1 \U1/U11  ( .A(\U1/pending_count [1]), .B(\U1/n24 ), .ZN(\U1/n19 )
         );
  INV_X1 \U1/U10  ( .A(\U1/N51 ), .ZN(\U1/n10 ) );
  OAI22_X1 \U1/U9  ( .A1(\U1/n4 ), .A2(\U1/n41 ), .B1(\U1/n7 ), .B2(\U1/n10 ), 
        .ZN(\U1/n44 ) );
  INV_X1 \U1/U8  ( .A(\U1/N52 ), .ZN(\U1/n9 ) );
  OAI22_X1 \U1/U7  ( .A1(\U1/n4 ), .A2(\U1/n42 ), .B1(\U1/n7 ), .B2(\U1/n9 ), 
        .ZN(\U1/n43 ) );
  XNOR2_X1 \U1/U6  ( .A(\U1/n4 ), .B(\U1/n23 ), .ZN(\U1/n54 ) );
  AND2_X1 \U1/U5  ( .A1(\U1/n23 ), .A2(\U1/n4 ), .ZN(\U1/n22 ) );
  INV_X1 \U1/U4  ( .A(\U1/n7 ), .ZN(\U1/n4 ) );
  OAI211_X1 \U1/U3  ( .C1(\U1/pending_count [1]), .C2(\U1/pending_count [0]), 
        .A(\U1/n6 ), .B(\U1/n5 ), .ZN(\U1/n7 ) );
  DFFR_X1 \U1/pending_count_reg[1]  ( .D(\U1/n53 ), .CK(clkA), .RN(rstA_n), 
        .Q(\U1/pending_count [1]) );
  DFFR_X1 \U1/pending_count_reg[0]  ( .D(\U1/n54 ), .CK(clkA), .RN(rstA_n), 
        .Q(\U1/pending_count [0]) );
  DFFR_X1 \U1/p_state_reg[1]  ( .D(\U1/n55 ), .CK(clkA), .RN(rstA_n), .Q(
        \U1/n34 ), .QN(\U1/n6 ) );
  DFFR_X1 \U1/p_state_reg[0]  ( .D(\U1/n56 ), .CK(clkA), .RN(rstA_n), .Q(
        \U1/p_state[0] ), .QN(\U1/n5 ) );
  NAND2_X1 \U1/U38  ( .A1(\U1/n7 ), .A2(\U1/n32 ), .ZN(\U1/n56 ) );
  NAND2_X1 \U1/U35  ( .A1(\U1/p_state[0] ), .A2(\U1/n6 ), .ZN(\U1/n31 ) );
  NAND2_X1 \U1/U28  ( .A1(\U1/n24 ), .A2(\U1/n8 ), .ZN(\U1/n23 ) );
  XOR2_X1 \U1/U23  ( .A(\U1/n21 ), .B(\U1/n22 ), .Z(\U1/n20 ) );
  XOR2_X1 \U1/U22  ( .A(\U1/n19 ), .B(\U1/n20 ), .Z(\U1/n53 ) );
  DFFR_X1 \U1/producer_pulse_count_reg[7]  ( .D(\U1/n43 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[7]), .QN(\U1/n42 ) );
  DFFR_X1 \U1/producer_pulse_count_reg[6]  ( .D(\U1/n44 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[6]), .QN(\U1/n41 ) );
  DFFR_X1 \U1/producer_pulse_count_reg[5]  ( .D(\U1/n45 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[5]), .QN(\U1/n40 ) );
  DFFR_X1 \U1/producer_pulse_count_reg[4]  ( .D(\U1/n46 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[4]), .QN(\U1/n39 ) );
  DFFR_X1 \U1/producer_pulse_count_reg[3]  ( .D(\U1/n47 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[3]), .QN(\U1/n38 ) );
  DFFR_X1 \U1/producer_pulse_count_reg[2]  ( .D(\U1/n48 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[2]), .QN(\U1/n37 ) );
  DFFR_X1 \U1/producer_pulse_count_reg[1]  ( .D(\U1/n49 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[1]), .QN(\U1/n36 ) );
  DFFR_X1 \U1/producer_pulse_count_reg[0]  ( .D(\U1/n50 ), .CK(clkA), .RN(
        rstA_n), .Q(producer_pulse_count[0]), .QN(\U1/n35 ) );
  DFFR_X1 \U1/cmd_req_reg  ( .D(\U1/n52 ), .CK(clkA), .RN(rstA_n), .Q(cmd_req), 
        .QN(\U1/n33 ) );
  \**SEQGEN**  \U1/ack_sync_ff1_reg  ( .clear(\U1/n1 ), .preset(1'b0), 
        .next_state(ack), .clocked_on(clkA), .data_in(1'b0), .enable(1'b0), 
        .Q(\U1/ack_sync_ff1 ), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \U1/ack_sync_ff2_reg  ( .clear(\U1/n1 ), .preset(1'b0), 
        .next_state(\U1/ack_sync_ff1 ), .clocked_on(clkA), .data_in(1'b0), 
        .enable(1'b0), .Q(ack_sync_ff2), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  XOR2_X1 \U1/add_127/U1  ( .A(\U1/add_127/carry [7]), .B(
        producer_pulse_count[7]), .Z(\U1/N52 ) );
  HA_X1 \U1/add_127/U1_1_1  ( .A(producer_pulse_count[1]), .B(
        producer_pulse_count[0]), .CO(\U1/add_127/carry [2]), .S(\U1/N46 ) );
  HA_X1 \U1/add_127/U1_1_2  ( .A(producer_pulse_count[2]), .B(
        \U1/add_127/carry [2]), .CO(\U1/add_127/carry [3]), .S(\U1/N47 ) );
  HA_X1 \U1/add_127/U1_1_3  ( .A(producer_pulse_count[3]), .B(
        \U1/add_127/carry [3]), .CO(\U1/add_127/carry [4]), .S(\U1/N48 ) );
  HA_X1 \U1/add_127/U1_1_4  ( .A(producer_pulse_count[4]), .B(
        \U1/add_127/carry [4]), .CO(\U1/add_127/carry [5]), .S(\U1/N49 ) );
  HA_X1 \U1/add_127/U1_1_5  ( .A(producer_pulse_count[5]), .B(
        \U1/add_127/carry [5]), .CO(\U1/add_127/carry [6]), .S(\U1/N50 ) );
  HA_X1 \U1/add_127/U1_1_6  ( .A(producer_pulse_count[6]), .B(
        \U1/add_127/carry [6]), .CO(\U1/add_127/carry [7]), .S(\U1/N51 ) );
  INV_X1 \U2/U10  ( .A(rstB_n), .ZN(\U2/n4 ) );
  INV_X1 \U2/U9  ( .A(\U2/req_sync_ff2 ), .ZN(\U2/n1 ) );
  AOI211_X1 \U2/U8  ( .C1(\U2/n3 ), .C2(\U2/n1 ), .A(\U2/e_state [2]), .B(
        \U2/e_state [0]), .ZN(\U2/n10 ) );
  NOR2_X1 \U2/U7  ( .A1(\U2/e_state [2]), .A2(\U2/n7 ), .ZN(\U2/n9 ) );
  NAND3_X1 \U2/U6  ( .A1(\U2/n7 ), .A2(\U2/n6 ), .A3(\U2/e_state [2]), .ZN(
        \U2/n5 ) );
  XNOR2_X1 \U2/U5  ( .A(\U2/e_state [0]), .B(\U2/e_state [1]), .ZN(\U2/n7 ) );
  OAI22_X1 \U2/U4  ( .A1(\U2/n5 ), .A2(\U2/n1 ), .B1(\U2/e_state [2]), .B2(
        \U2/n6 ), .ZN(\U2/n8 ) );
  INV_X1 \U2/U3  ( .A(\U2/n5 ), .ZN(ack) );
  NAND2_X1 \U2/U11  ( .A1(\U2/e_state [1]), .A2(\U2/e_state [0]), .ZN(\U2/n6 )
         );
  DFFR_X1 \U2/e_state_reg[1]  ( .D(\U2/n9 ), .CK(clkB), .RN(rstB_n), .Q(
        \U2/e_state [1]), .QN(\U2/n3 ) );
  DFFR_X1 \U2/e_state_reg[2]  ( .D(\U2/n8 ), .CK(clkB), .RN(rstB_n), .Q(
        \U2/e_state [2]) );
  DFFR_X1 \U2/e_state_reg[0]  ( .D(\U2/n10 ), .CK(clkB), .RN(rstB_n), .Q(
        \U2/e_state [0]) );
  \**SEQGEN**  \U2/req_sync_ff1_reg  ( .clear(\U2/n4 ), .preset(1'b0), 
        .next_state(cmd_req), .clocked_on(clkB), .data_in(1'b0), .enable(1'b0), 
        .Q(\U2/req_sync_ff1 ), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \U2/req_sync_ff2_reg  ( .clear(\U2/n4 ), .preset(1'b0), 
        .next_state(\U2/req_sync_ff1 ), .clocked_on(clkB), .data_in(1'b0), 
        .enable(1'b0), .Q(\U2/req_sync_ff2 ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  INV_X1 \U3/U20  ( .A(rstA_n), .ZN(\U3/n1 ) );
  OAI22_X1 \U3/U19  ( .A1(\U3/n18 ), .A2(\U3/n2 ), .B1(\U3/n19 ), .B2(
        exec_count[0]), .ZN(\U3/n27 ) );
  INV_X1 \U3/U18  ( .A(\U3/N6 ), .ZN(\U3/n9 ) );
  OAI22_X1 \U3/U17  ( .A1(\U3/n17 ), .A2(\U3/n2 ), .B1(\U3/n19 ), .B2(\U3/n9 ), 
        .ZN(\U3/n26 ) );
  INV_X1 \U3/U16  ( .A(ack_sync_ff2), .ZN(\U3/n10 ) );
  NOR3_X1 \U3/U15  ( .A1(\U3/n10 ), .A2(\U3/ack_sync_ff2_d ), .A3(\U3/n2 ), 
        .ZN(\U3/l_next_state ) );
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
  DFFR_X1 \U3/l_state_reg  ( .D(\U3/l_next_state ), .CK(clkA), .RN(rstA_n), 
        .Q(\U3/n2 ), .QN(\U3/n19 ) );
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
  \**SEQGEN**  \U3/ack_sync_ff2_d_reg  ( .clear(\U3/n1 ), .preset(1'b0), 
        .next_state(ack_sync_ff2), .clocked_on(clkA), .data_in(1'b0), .enable(
        1'b0), .Q(\U3/ack_sync_ff2_d ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  XOR2_X1 \U3/add_76/U1  ( .A(\U3/add_76/carry [7]), .B(exec_count[7]), .Z(
        \U3/N12 ) );
  HA_X1 \U3/add_76/U1_1_1  ( .A(exec_count[1]), .B(exec_count[0]), .CO(
        \U3/add_76/carry [2]), .S(\U3/N6 ) );
  HA_X1 \U3/add_76/U1_1_2  ( .A(exec_count[2]), .B(\U3/add_76/carry [2]), .CO(
        \U3/add_76/carry [3]), .S(\U3/N7 ) );
  HA_X1 \U3/add_76/U1_1_3  ( .A(exec_count[3]), .B(\U3/add_76/carry [3]), .CO(
        \U3/add_76/carry [4]), .S(\U3/N8 ) );
  HA_X1 \U3/add_76/U1_1_4  ( .A(exec_count[4]), .B(\U3/add_76/carry [4]), .CO(
        \U3/add_76/carry [5]), .S(\U3/N9 ) );
  HA_X1 \U3/add_76/U1_1_5  ( .A(exec_count[5]), .B(\U3/add_76/carry [5]), .CO(
        \U3/add_76/carry [6]), .S(\U3/N10 ) );
  HA_X1 \U3/add_76/U1_1_6  ( .A(exec_count[6]), .B(\U3/add_76/carry [6]), .CO(
        \U3/add_76/carry [7]), .S(\U3/N11 ) );
endmodule

