// ==============================================================================
// Module Name: reg_controller_8bit
// Description: Two 8-Bit Registers (A and B) with Shift, Freeze, and Swap Logic.
// Requirements:
//   1. Normal cycle: A loads input din, while B loads current A (so B always
//      contains the previous value of A - 2-stage shift register / pipeline).
//   2. If freeze = 1: Both registers A and B hold their current values.
//   3. If swap = 1: A and B exchange values in one clock cycle (A <= B, B <= A).
//   4. Control priority: freeze has higher precedence than swap.
//   5. Active-low asynchronous reset (rst_n) initializes A and B to 8'h00.
// ==============================================================================

`timescale 1ns / 1ps

module reg_controller_8bit (
    input  wire       clk,     // System clock
    input  wire       rst_n,   // Active-low asynchronous reset
    input  wire [7:0] din,     // 8-bit data input
    input  wire       freeze,  // 1: Hold both A and B
    input  wire       swap,    // 1: Exchange values of A and B in 1 cycle
    output reg  [7:0] A,       // 8-bit Register A
    output reg  [7:0] B        // 8-bit Register B
);

    // ==========================================================================
    // Synchronous Register Transfer Logic:
    // Uses non-blocking assignments (<=) for safe, hazard-free simultaneous
    // register updates on clock rising edge.
    // ==========================================================================
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            A <= 8'h00;
            B <= 8'h00;
        end else if (freeze) begin
            // Requirement: If freeze = 1, both A and B must hold
            A <= A;
            B <= B;
        end else if (swap) begin
            // Requirement: If swap = 1, A and B exchange values in one cycle
            A <= B;
            B <= A;
        end else begin
            // Normal Operation:
            // - A loads input din
            // - B loads current value of A (thus B always contains previous A)
            A <= din;
            B <= A;
        end
    end

endmodule
