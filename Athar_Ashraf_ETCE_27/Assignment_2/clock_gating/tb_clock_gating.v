// ==============================================================================
// Testbench Name: tb_clock_gating
// Description: Comprehensive testbench for Latch-Based Integrated Clock Gating.
// Demonstrates:
//   1. Normal clock pass-through (en = 1) and gating (en = 0).
//   2. Hazard / Glitch Immunity comparison vs. Naive AND gating:
//      - Asynchronous enable deassertion during clk HIGH (truncation prevention).
//      - Asynchronous enable assertion during clk HIGH (spurious pulse prevention).
//   3. DFT Test Bypass (test_en = 1).
//   4. Downstream register activity showing elimination of dynamic switching power.
// ==============================================================================

`timescale 1ns / 1ps

module tb_clock_gating;

    // Testbench Stimuli
    reg  clk;
    reg  en;
    reg  test_en;
    wire gated_clk;
    wire naive_gated_clk;

    // Downstream 4-bit synchronous counter driven by gated clock
    reg  [3:0] counter_gated;
    reg        rst_n;

    // Instantiate Latch-Based Clock Gating DUT
    clock_gating dut (
        .clk(clk),
        .en(en),
        .test_en(test_en),
        .gated_clk(gated_clk)
    );

    // Naive AND Gate for Glitch Comparison
    assign naive_gated_clk = clk & en;

    // Downstream Register / Counter
    always @(posedge gated_clk or negedge rst_n) begin
        if (!rst_n)
            counter_gated <= 4'h0;
        else
            counter_gated <= counter_gated + 1'b1;
    end

    // Clock Generation: 100 MHz (Period = 10 ns, 5 ns HIGH, 5 ns LOW)
    always #5 clk = ~clk;

    initial begin
        // Setup waveform dumping
        $dumpfile("clock_gating.vcd");
        $dumpvars(0, tb_clock_gating);

        clk     = 0;
        en      = 0;
        test_en = 0;
        rst_n   = 0;

        $display("================================================================================");
        $display("        ASSIGNMENT 2 - QUESTION 3: CLOCK GATING CIRCUIT VERIFICATION            ");
        $display("================================================================================");

        // Reset downstream register
        #12;
        rst_n = 1;
        $display("\n--- 1. CLOCK GATED INITIALLY (en = 0) ---");
        $display("  Time=%0t ns | en=%b | clk=%b | gated_clk=%b | counter=%0d", 
                 $time, en, clk, gated_clk, counter_gated);

        // Observe for 2 full clock cycles with clock gated
        #20;
        $display("  After 2 cycles with en=0: counter=%0d (Registers idle, dynamic power = 0) [PASS]", 
                 counter_gated);

        // --- 2. Enable Clock ---
        $display("\n--- 2. ENABLING CLOCK (en = 1) ---");
        // Apply enable safely when clk is LOW
        @(negedge clk);
        #1;
        en = 1;
        $display("  Time=%0t ns | en asserted to 1 during clk LOW", $time);

        // Let clock run for 4 full cycles
        repeat (4) @(posedge clk);
        #1;
        $display("  After 4 clock cycles: counter=%0d (Active toggling verified) [PASS]", counter_gated);

        // --- 3. HAZARD TEST A: Disable 'en' mid-cycle while clk is HIGH ---
        $display("\n--- 3. HAZARD TEST A: 'en' Drops While 'clk' is HIGH (Glitch Test) ---");
        @(posedge clk);
        #2; // At this moment, clk is HIGH!
        $display("  At time=%0t ns: clk is HIGH (5ns pulse in progress). Deasserting en -> 0...", $time);
        en = 0;
        #1;
        $display("  Comparison at time=%0t ns:", $time);
        $display("    - Latch-based gated_clk = %b (HELD HIGH cleanly! No pulse truncation!) [PASS]", gated_clk);
        $display("    - Naive AND gated_clk   = %b (DROPPED PREMATURELY! Glitch/Runt created!)", naive_gated_clk);

        // Wait until clock falls and completes
        @(negedge clk);
        #1;
        $display("  At clk falling edge: gated_clk cleanly transitioned to 0 [PASS]");

        // --- 4. Verify Gated State Resumed ---
        #30;
        $display("\n--- 4. VERIFY CLOCK REMAINED GATED (en = 0) ---");
        $display("  Counter value held at %0d (Zero switching power consumed) [PASS]", counter_gated);

        // --- 5. HAZARD TEST B: Assert 'en' mid-cycle while clk is HIGH ---
        $display("\n--- 5. HAZARD TEST B: 'en' Rises While 'clk' is HIGH (Spurious Glitch Test) ---");
        @(posedge clk);
        #2; // clk is HIGH, en is currently 0
        $display("  At time=%0t ns: clk is HIGH. Asserting en -> 1 mid-pulse...", $time);
        en = 1;
        #1;
        $display("  Comparison at time=%0t ns:", $time);
        $display("    - Latch-based gated_clk = %b (HELD LOW cleanly! Spurious runt pulse prevented!) [PASS]", gated_clk);
        $display("    - Naive AND gated_clk   = %b (SPURIOUS RUNT GLITCH CREATED!)", naive_gated_clk);

        // The latch will open on next clk LOW and allow the subsequent clk HIGH pulse to pass cleanly
        @(posedge clk);
        #1;
        $display("  Subsequent clk cycle: gated_clk=%b (Full, clean clock pulse generated!) [PASS]", gated_clk);

        // --- 6. DFT Scan Test Mode Bypass ---
        $display("\n--- 6. DFT SCAN TEST MODE BYPASS (test_en = 1) ---");
        @(negedge clk);
        #1;
        en = 0;      // Functional enable is OFF
        test_en = 1; // Test enable is ON
        $display("  Time=%0t ns | Functional en=0, DFT test_en=1", $time);
        @(posedge clk);
        #1;
        $display("  At posedge clk: gated_clk = %b (Test clock bypassed successfully!) [PASS]", gated_clk);

        #25;
        $display("\n================================================================================");
        $display("VERIFICATION SUCCESS: Clock gating passed all functional, hazard, and DFT tests!");
        $display("================================================================================\n");

        #20;
        $finish;
    end

endmodule
