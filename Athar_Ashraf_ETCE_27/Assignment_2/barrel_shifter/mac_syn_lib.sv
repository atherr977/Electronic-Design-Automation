/////////////////////////////////////////////////////////////
// Created by: Synopsys Design Compiler(R)
// Version   : V-2023.12-SP3
// Date      : Mon Oct 12 16:13:07 2026
/////////////////////////////////////////////////////////////


module barrel_shifter_4bit ( data_in, shift_amt, mode, data_out );
  input [3:0] data_in;
  input [1:0] shift_amt;
  input [1:0] mode;
  output [3:0] data_out;
  wire   N0, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14, N15,
         N16, N17, N18, N19, N20, N21, N22, N23, N24, N25, N26, N27, N28, N29,
         N30, N31, N32, N33, N34, N35, N36, N37;

  GTECH_AND2 C6 ( .A(N8), .B(N9), .Z(N10) );
  GTECH_OR2 C8 ( .A(mode[1]), .B(N9), .Z(N11) );
  GTECH_OR2 C11 ( .A(N8), .B(mode[0]), .Z(N13) );
  GTECH_AND2 C13 ( .A(mode[1]), .B(mode[0]), .Z(N15) );
  GTECH_AND2 C21 ( .A(N16), .B(N17), .Z(N18) );
  GTECH_OR2 C23 ( .A(shift_amt[1]), .B(N17), .Z(N19) );
  GTECH_OR2 C26 ( .A(N16), .B(shift_amt[0]), .Z(N21) );
  GTECH_AND2 C28 ( .A(shift_amt[1]), .B(shift_amt[0]), .Z(N23) );
  SELECT_OP C115 ( .DATA1(data_in), .DATA2({data_in[2:0], 1'b0}), .DATA3({
        data_in[1:0], 1'b0, 1'b0}), .DATA4({data_in[0], 1'b0, 1'b0, 1'b0}), 
        .CONTROL1(N0), .CONTROL2(N1), .CONTROL3(N2), .CONTROL4(N3), .Z({N27, 
        N26, N25, N24}) );
  GTECH_BUF B_0 ( .A(N18), .Z(N0) );
  GTECH_BUF B_1 ( .A(N20), .Z(N1) );
  GTECH_BUF B_2 ( .A(N22), .Z(N2) );
  GTECH_BUF B_3 ( .A(N23), .Z(N3) );
  SELECT_OP C116 ( .DATA1(data_in), .DATA2({1'b0, data_in[3:1]}), .DATA3({1'b0, 
        1'b0, data_in[3:2]}), .DATA4({1'b0, 1'b0, 1'b0, data_in[3]}), 
        .CONTROL1(N0), .CONTROL2(N1), .CONTROL3(N2), .CONTROL4(N3), .Z({N31, 
        N30, N29, N28}) );
  SELECT_OP C117 ( .DATA1(data_in[2:0]), .DATA2({data_in[1:0], data_in[3]}), 
        .DATA3({data_in[0], data_in[3:2]}), .DATA4(data_in[3:1]), .CONTROL1(N0), .CONTROL2(N1), .CONTROL3(N2), .CONTROL4(N3), .Z({N34, N33, N32}) );
  SELECT_OP C118 ( .DATA1(data_in[3:1]), .DATA2({data_in[0], data_in[3:2]}), 
        .DATA3({data_in[1:0], data_in[3]}), .DATA4(data_in[2:0]), .CONTROL1(N0), .CONTROL2(N1), .CONTROL3(N2), .CONTROL4(N3), .Z({N37, N36, N35}) );
  SELECT_OP C119 ( .DATA1({N27, N26, N25, N24}), .DATA2({N31, N30, N29, N28}), 
        .DATA3({N27, N34, N33, N32}), .DATA4({N37, N36, N35, N28}), .CONTROL1(
        N4), .CONTROL2(N5), .CONTROL3(N6), .CONTROL4(N7), .Z(data_out) );
  GTECH_BUF B_4 ( .A(N10), .Z(N4) );
  GTECH_BUF B_5 ( .A(N12), .Z(N5) );
  GTECH_BUF B_6 ( .A(N14), .Z(N6) );
  GTECH_BUF B_7 ( .A(N15), .Z(N7) );
  GTECH_NOT I_0 ( .A(mode[1]), .Z(N8) );
  GTECH_NOT I_1 ( .A(mode[0]), .Z(N9) );
  GTECH_NOT I_2 ( .A(N11), .Z(N12) );
  GTECH_NOT I_3 ( .A(N13), .Z(N14) );
  GTECH_NOT I_4 ( .A(shift_amt[1]), .Z(N16) );
  GTECH_NOT I_5 ( .A(shift_amt[0]), .Z(N17) );
  GTECH_NOT I_6 ( .A(N19), .Z(N20) );
  GTECH_NOT I_7 ( .A(N21), .Z(N22) );
endmodule

