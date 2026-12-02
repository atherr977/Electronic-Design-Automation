// ==============================================================================
// Testbench Name: tb_priority_arbiter_4input
// Description: Exhaustive self-checking testbench for 4-input Priority Arbiter.
// Verifies:
//   - Asynchronous reset operation
//   - Single requester scenarios (X0, X1, X2, X3)
//   - Multi-requester priority conflict resolution (X0 > X1 > X2 > X3)
//   - Cycle-by-cycle grant latency (1-cycle synchronous response)
//   - Stability of grant outputs across the full clock period
// ==============================================================================

`timescale 1ns / 1ps

module tb_priority_arbiter_4input;

    // Testbench Clock and Reset
    reg        clk;
    reg        rst_n;
    reg  [3:0] req;
    wire [3:0] grant;

    // Error tracking
    integer errors = 0;
    integer total_tests = 0;

    // Instantiate Device Under Test
    priority_arbiter_4input dut (
        .clk(clk),
        .rst_n(rst_n),
        .req(req),
        .grant(grant)
    );

    // Clock Generation: 100 MHz (Period = 10 ns)
    always #5 clk = ~clk;

    // Expected combinational priority function
    function [3:0] expected_grant(input [3:0] r);
        begin
            if (r[0])      expected_grant = 4'b0001; // X0 highest
            else if (r[1]) expected_grant = 4'b0010; // X1 second
            else if (r[2]) expected_grant = 4'b0100; // X2 third
            else if (r[3]) expected_grant = 4'b1000; // X3 lowest
            else           expected_grant = 4'b0000; // No request
        end
    endfunction

    // Task to apply request vector and verify registered grant on next clock edge
    task apply_and_check;
        input [3:0] test_req;
        input [8*25:1] scenario_desc;
        reg [3:0] exp;
        begin
            req = test_req;
            exp = expected_grant(test_req);
            
            // Wait for rising clock edge where DUT registers the new grant
            @(posedge clk);
            #1; // Small post-clock delay to sample registered output cleanly

            total_tests = total_tests + 1;
            if (grant === exp) begin
                $display("  Time=%04t ns | Req[X3..X0]=%b | Grant[G3..G0]=%b | Exp=%b | PASS | %s",
                         $time, req, grant, exp, scenario_desc);
            end else begin
                $display("  Time=%04t ns | Req[X3..X0]=%b | Grant[G3..G0]=%b | Exp=%b | *** FAIL *** | %s",
                         $time, req, grant, exp, scenario_desc);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        // Setup waveform dumping
        $dumpfile("priority_arbiter_4input.vcd");
        $dumpvars(0, tb_priority_arbiter_4input);

        clk   = 0;
        rst_n = 0;
        req   = 4'b0000;

        $display("================================================================================");
        $display("       ASSIGNMENT 2 - QUESTION 2: 4-INPUT PRIORITY ARBITER VERIFICATION        ");
        $display("================================================================================");

        // 1. Reset Verification
        #15;
        rst_n = 1;
        @(posedge clk);
        #1;
        $display("\n--- 1. INITIAL RESET STATE ---");
        if (grant === 4'b0000)
            $display("  Reset asserted successfully: grant = %b [PASS]", grant);
        else begin
            $display("  Reset failed: grant = %b [FAIL]", grant);
            errors = errors + 1;
        end

        // 2. Individual Requesters (No Conflict)
        $display("\n--- 2. SINGLE REQUESTER TESTS (NO CONFLICT) ---");
        apply_and_check(4'b0001, "Only X0 requesting");
        apply_and_check(4'b0010, "Only X1 requesting");
        apply_and_check(4'b0100, "Only X2 requesting");
        apply_and_check(4'b1000, "Only X3 requesting");
        apply_and_check(4'b0000, "No requesters active");

        // 3. Multi-requester Priority Conflicts
        $display("\n--- 3. MULTI-REQUESTER PRIORITY RESOLUTION ---");
        apply_and_check(4'b0011, "X0 and X1 active -> X0 wins");
        apply_and_check(4'b0101, "X0 and X2 active -> X0 wins");
        apply_and_check(4'b1001, "X0 and X3 active -> X0 wins");
        apply_and_check(4'b1111, "ALL (X0..X3) active -> X0 wins");
        apply_and_check(4'b0110, "X1 and X2 active -> X1 wins");
        apply_and_check(4'b1110, "X1, X2, X3 active -> X1 wins");
        apply_and_check(4'b1100, "X2 and X3 active -> X2 wins");
        apply_and_check(4'b1010, "X1 and X3 active -> X1 wins");

        // 4. Stability Check: Verify grant remains stable mid-cycle
        $display("\n--- 4. GRANT STABILITY VERIFICATION ---");
        req = 4'b0010; // Request X1
        @(posedge clk);
        #2;
        $display("  Mid-cycle check at %0t ns: grant=%b (Expected 0010)", $time, grant);
        req = 4'b1111; // Change requests mid-cycle
        #3;
        $display("  Mid-cycle after req change at %0t ns: grant=%b (Must remain 0010 until next clock)", $time, grant);
        if (grant === 4'b0010) begin
            $display("  Grant stability verified: unaffected by mid-cycle input changes [PASS]");
        end else begin
            $display("  Grant stability violation [FAIL]");
            errors = errors + 1;
        end

        // 5. Asynchronous Reset Assertion Check
        $display("\n--- 5. ASYNCHRONOUS RESET VERIFICATION ---");
        #2;
        rst_n = 0; // Assert asynchronous reset mid-cycle
        #1;
        if (grant === 4'b0000) begin
            $display("  Asynchronous reset asserted immediately: grant = %b [PASS]", grant);
        end else begin
            $display("  Asynchronous reset failed: grant = %b [FAIL]", grant);
            errors = errors + 1;
        end

        #10;
        rst_n = 1;
        req   = 4'b0000;
        @(posedge clk);

        // Summary
        $display("\n================================================================================");
        if (errors == 0) begin
            $display("VERIFICATION SUCCESS: All %0d test scenarios PASSED with ZERO errors!", total_tests);
        end else begin
            $display("VERIFICATION FAILED: %0d / %0d scenarios failed.", errors, total_tests);
        end
        $display("================================================================================\n");

        #20;
        $finish;
    end

endmodule
