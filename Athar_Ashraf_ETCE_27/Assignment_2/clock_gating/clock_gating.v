// ==============================================================================
// Module Name: clock_gating
// Description: Latch-Based Integrated Clock Gating (ICG) Circuit.
// Purpose:
//   Reduces dynamic power consumption in synchronous digital systems by disabling
//   the clock tree to idle blocks (P_dynamic = alpha * C * Vdd^2 * f).
//
// Glitch-Free Architecture:
//   - A naive AND gate (gated_clk = clk & en) causes dangerous runt pulses / glitches
//     if 'en' transitions while 'clk' is HIGH.
//   - This design uses an active-low transparent latch (latches on clk HIGH, transparent
//     on clk LOW) preceding the AND gate.
//   - When clk = 0: Latch is transparent. Any transition on 'en' safely passes
//     because the AND gate output is already held at 0.
//   - When clk = 1: Latch holds its state. Any mid-cycle changes on 'en' are blocked,
//     preventing premature truncation or spurious pulses on 'gated_clk'.
//   - Includes 'test_en' (DFT Scan Enable) for 100% test coverage in Synopsys flows.
// ==============================================================================

`timescale 1ns / 1ps

module clock_gating (
    input  wire clk,        // Free-running master clock
    input  wire en,         // Functional clock enable (1: enable clock, 0: gate clock)
    input  wire test_en,    // DFT Scan/Test mode enable (bypasses gating when 1)
    output wire gated_clk   // Glitch-free gated clock output
);

    // Internal latched enable
    reg en_latched;

    // Combined enable: functional enable OR scan test enable
    wire en_effective;
    assign en_effective = en | test_en;

    // ==========================================================================
    // Negative-Level Sensitive Transparent Latch:
    // Transparent when clk == 0; Latches (holds) when clk == 1.
    // In ASIC libraries, this maps directly to an ICG standard cell (e.g. CKLNQD1).
    // ==========================================================================
    always @(clk or en_effective) begin
        if (!clk) begin
            en_latched <= en_effective;
        end
    end

    // Gating AND gate
    assign gated_clk = clk & en_latched;

endmodule
