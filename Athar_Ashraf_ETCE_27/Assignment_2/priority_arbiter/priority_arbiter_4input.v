// ==============================================================================
// Module Name: priority_arbiter_4input
// Description: 4-Input Synchronous Priority Arbiter for a Shared Bus System.
// Requirements:
//   a. 4 requesters: X0, X1, X2, X3
//   b. X0 has the HIGHEST priority; X3 has the LOWEST priority.
//   c. Resolves conflicts in favor of the highest-priority active requester.
//   d. Resolves conflicts and updates grant in a single clock cycle.
//   e. Grant output remains stable for the entire clock cycle until the next
//      clock edge or until reset is asserted.
//   f. Combinational gate count < 20 gates (implemented in ~6 gates).
//
// Mapping:
//   req[0] = X0 (Highest Priority)  -> grant[0] = G0
//   req[1] = X1 (Second Priority)   -> grant[1] = G1
//   req[2] = X2 (Third Priority)    -> grant[2] = G2
//   req[3] = X3 (Lowest Priority)   -> grant[3] = G3
// ==============================================================================

`timescale 1ns / 1ps

module priority_arbiter_4input (
    input  wire       clk,      // System clock
    input  wire       rst_n,    // Active-low asynchronous reset
    input  wire [3:0] req,      // Request vector: req[0]=X0, req[1]=X1, req[2]=X2, req[3]=X3
    output reg  [3:0] grant     // Registered grant vector: grant[0]=G0 ... grant[3]=G3
);

    // ==========================================================================
    // Combinational Priority Resolution Logic:
    // Fixed priority: X0 > X1 > X2 > X3
    // Mutual exclusion: Exactly one (or zero) grant signal is active at any time.
    //
    // Gate Count Breakdown:
    //   next_grant[0] = req[0]                                     -> 0 gates (wire)
    //   next_grant[1] = req[1] & ~req[0]                           -> 2 gates (1 NOT, 1 AND2)
    //   next_grant[2] = req[2] & ~(req[0] | req[1])                -> 2 gates (1 NOR2, 1 AND2)
    //   next_grant[3] = req[3] & ~(req[0] | req[1] | req[2])       -> 2 gates (1 NOR3, 1 AND2)
    // Total combinational gates = ~6 gates (Well under the 20-gate requirement!)
    // ==========================================================================
    wire [3:0] next_grant;

    assign next_grant[0] = req[0];
    assign next_grant[1] = req[1] & (~req[0]);
    assign next_grant[2] = req[2] & (~req[0]) & (~req[1]);
    assign next_grant[3] = req[3] & (~req[0]) & (~req[1]) & (~req[2]);

    // ==========================================================================
    // Sequential Output Register Stage:
    // Ensures grant output remains completely stable throughout the clock cycle
    // until the next rising clock edge or asynchronous reset.
    // ==========================================================================
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            grant <= 4'b0000;
        end else begin
            grant <= next_grant;
        end
    end

endmodule
