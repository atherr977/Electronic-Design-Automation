// ==============================================================================
// Testbench Name: tb_reg_controller_8bit
// Description: Exhaustive self-checking testbench for 8-bit Dual Register Controller.
// Verifies:
//   1. Asynchronous reset (rst_n = 0)
//   2. Normal pipeline operation (A loads din, B always loads previous A)
//   3. Freeze functionality (both A and B hold state)
//   4. Single-cycle Swap functionality (A and B exchange values)
//   5. Priority resolution when freeze and swap are asserted simultaneously
// ==============================================================================

`timescale 1ns / 1ps

module tb_reg_controller_8bit;

    // Testbench Stimuli
    reg        clk;
    reg        rst_n;
    reg  [7:0] din;
    reg        freeze;
    reg        swap;
    wire [7:0] A;
    wire [7:0] B;

    // Error and test tracking
    integer errors = 0;
    integer total_tests = 0;

    // Instantiate Device Under Test
    reg_controller_8bit dut (
        .clk(clk),
        .rst_n(rst_n),
        .din(din),
        .freeze(freeze),
        .swap(swap),
        .A(A),
        .B(B)
    );

    // Clock Generation: 100 MHz (Period = 10 ns)
    always #5 clk = ~clk;

    // Helper task to check expected register values
    task verify_state;
        input [7:0] exp_A;
        input [7:0] exp_B;
        input [8*30:1] operation_name;
        begin
            total_tests = total_tests + 1;
            if (A === exp_A && B === exp_B) begin
                $display("  Cycle=%02d | Time=%04t ns | din=0x%02h | frz=%b | swp=%b | A=0x%02h | B=0x%02h | PASS | %s",
                         total_tests, $time, din, freeze, swap, A, B, operation_name);
            end else begin
                $display("  Cycle=%02d | Time=%04t ns | din=0x%02h | frz=%b | swp=%b | A=0x%02h (exp 0x%02h) | B=0x%02h (exp 0x%02h) | *** FAIL *** | %s",
                         total_tests, $time, din, freeze, swap, A, exp_A, B, exp_B, operation_name);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        // Setup waveform dumping
        $dumpfile("reg_controller_8bit.vcd");
        $dumpvars(0, tb_reg_controller_8bit);

        clk    = 0;
        rst_n  = 0;
        din    = 8'h00;
        freeze = 0;
        swap   = 0;

        $display("================================================================================");
        $display("     ASSIGNMENT 2 - QUESTION 4: DUAL 8-BIT REGISTERS (A & B) VERIFICATION      ");
        $display("================================================================================");

        // 1. Asynchronous Reset
        #12;
        rst_n = 1;
        $display("\n--- 1. ASYNCHRONOUS RESET ---");
        verify_state(8'h00, 8'h00, "Reset asserted (A=0, B=0)");

        // 2. Normal Clocking (A loads din, B loads previous A)
        $display("\n--- 2. NORMAL OPERATION (Shift Pipeline) ---");
        
        // Cycle 1: Load 8'h11 into A (B gets old A = 0x00)
        @(negedge clk);
        din = 8'h11; freeze = 0; swap = 0;
        @(posedge clk); #1;
        verify_state(8'h11, 8'h00, "Normal load: A=0x11, B=prev A (0x00)");

        // Cycle 2: Load 8'h22 into A (B gets old A = 0x11)
        @(negedge clk);
        din = 8'h22;
        @(posedge clk); #1;
        verify_state(8'h22, 8'h11, "Normal load: A=0x22, B=prev A (0x11)");

        // Cycle 3: Load 8'h33 into A (B gets old A = 0x22)
        @(negedge clk);
        din = 8'h33;
        @(posedge clk); #1;
        verify_state(8'h33, 8'h22, "Normal load: A=0x33, B=prev A (0x22)");

        // 3. Freeze Operation (both hold)
        $display("\n--- 3. FREEZE OPERATION (freeze = 1) ---");
        
        // Cycle 4: Freeze active, new din should be ignored
        @(negedge clk);
        din = 8'h44; freeze = 1; swap = 0;
        @(posedge clk); #1;
        verify_state(8'h33, 8'h22, "Freeze active: A and B held");

        // Cycle 5: Second cycle of freeze
        @(negedge clk);
        din = 8'h55; freeze = 1; swap = 0;
        @(posedge clk); #1;
        verify_state(8'h33, 8'h22, "Freeze held 2nd cycle: A and B held");

        // 4. Swap Operation (A and B exchange values in 1 cycle)
        $display("\n--- 4. SWAP OPERATION (swap = 1) ---");

        // Cycle 6: Swap A (0x33) and B (0x22)
        @(negedge clk);
        din = 8'h66; freeze = 0; swap = 1;
        @(posedge clk); #1;
        verify_state(8'h22, 8'h33, "Swap executed: A=0x22, B=0x33");

        // Cycle 7: Swap back
        @(negedge clk);
        din = 8'h77; freeze = 0; swap = 1;
        @(posedge clk); #1;
        verify_state(8'h33, 8'h22, "Swap back: A=0x33, B=0x22");

        // 5. Freeze Priority over Swap
        $display("\n--- 5. CONFLICT TEST (freeze = 1 AND swap = 1) ---");
        
        // Cycle 8: Both freeze and swap asserted -> Freeze must dominate
        @(negedge clk);
        din = 8'h88; freeze = 1; swap = 1;
        @(posedge clk); #1;
        verify_state(8'h33, 8'h22, "Freeze dominates Swap: A and B hold");

        // 6. Resume Normal Operation
        $display("\n--- 6. RESUME NORMAL OPERATION ---");
        
        // Cycle 9: Load 8'h99 into A (B gets previous A = 0x33)
        @(negedge clk);
        din = 8'h99; freeze = 0; swap = 0;
        @(posedge clk); #1;
        verify_state(8'h99, 8'h33, "Normal load: A=0x99, B=prev A (0x33)");

        // Cycle 10: Load 8'hAA into A (B gets previous A = 0x99)
        @(negedge clk);
        din = 8'hAA; freeze = 0; swap = 0;
        @(posedge clk); #1;
        verify_state(8'hAA, 8'h99, "Normal load: A=0xAA, B=prev A (0x99)");

        // Summary
        $display("\n================================================================================");
        if (errors == 0) begin
            $display("VERIFICATION SUCCESS: All %0d test cycles PASSED with ZERO errors!", total_tests);
        end else begin
            $display("VERIFICATION FAILED: %0d / %0d cycles failed.", errors, total_tests);
        end
        $display("================================================================================\n");

        #20;
        $finish;
    end

endmodule
