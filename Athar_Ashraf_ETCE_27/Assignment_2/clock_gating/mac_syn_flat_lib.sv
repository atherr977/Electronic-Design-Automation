/////////////////////////////////////////////////////////////
// Created by: Synopsys Design Compiler(R)
// Version   : V-2023.12-SP3
// Date      : Mon Oct 12 16:12:22 2026
/////////////////////////////////////////////////////////////


module clock_gating ( clk, en, test_en, gated_clk );
  input clk, en, test_en;
  output gated_clk;
  wire   en_effective, N0, en_latched;

  \**SEQGEN**  en_latched_reg ( .clear(1'b0), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(1'b0), .data_in(en_effective), .enable(N0), .Q(en_latched), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b0) );
  GTECH_OR2 C16 ( .A(en), .B(test_en), .Z(en_effective) );
  GTECH_NOT I_0 ( .A(clk), .Z(N0) );
  GTECH_AND2 C19 ( .A(clk), .B(en_latched), .Z(gated_clk) );
endmodule

