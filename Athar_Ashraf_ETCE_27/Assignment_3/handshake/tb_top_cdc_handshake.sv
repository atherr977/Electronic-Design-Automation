`timescale 1ns/1ps

module tb_top_cdc_handshake;

    //
    // 1. Testbench signals
    //
    logic clkA;
    logic clkB;
    logic rstA_n;
    logic rstB_n;
    logic trigger_en;
    logic burst_mode;
    logic [7:0] exec_count;
    logic [7:0] producer_pulse_count;

    //
    // 2. DUT instantiation
    //
    top_cdc_handshake DUT (
        .clkA(clkA),
        .rstA_n(rstA_n),
        .clkB(clkB),
        .rstB_n(rstB_n),
        .trigger_en(trigger_en),
        .burst_mode(burst_mode),
        .exec_count(exec_count),
        .producer_pulse_count(producer_pulse_count)
    );

    //
    // 3. Clock A: 10 ns period
    //
    initial begin
        clkA = 1'b0;
        forever #5 clkA = ~clkA;
    end

    //
    // 4. Clock B: 23 ns period
    //
    initial begin
        clkB = 1'b0;
        #5;
        forever #11.5 clkB = ~clkB;
    end

    //
    // 5. Reset and stimulus
    //
    initial begin
        // Initial values
        rstA_n = 1'b0;
        rstB_n = 1'b0;
        trigger_en = 1'b0;
        burst_mode = 1'b0;

        // Apply reset
        #22;

        // Release reset
        rstA_n = 1'b1;
        rstB_n = 1'b1;

        // Enable burst mode
        burst_mode = 1'b1;

        // Apply one trigger
        #5;
        trigger_en = 1'b1;

        // Trigger duration: one clkA period
        #10;
        trigger_en = 1'b0;

        // Wait for both executions to complete
        wait (exec_count == 8'd2);

        // Allow a few more clock cycles
        #50;

        // Display simulation results
        $display("");
        $display("--------------------------------------------------");
        $display("           HANDSHAKE SIMULATION RESULTS           ");
        $display("--------------------------------------------------");
        $display("Producer Pulse Count = %0d", producer_pulse_count);
        $display("Execution Count      = %0d", exec_count);

        if (producer_pulse_count == exec_count && producer_pulse_count == 8'd2) begin
            $display("RESULT: SUCCESS!");
            $display("No command pulse lost.");
        end
        else begin
            $display("RESULT: FAILURE!");
            $display("Request count mismatch.");
        end

        $display("--------------------------------------------------");
        $finish;
    end

    //
    // 6. Monitor important signals
    //
    initial begin
        $monitor(
            "Time=%0t | trigger_en=%b | burst_mode=%b | Producer_Count=%0d | Exec_Count=%0d",
            $time,
            trigger_en,
            burst_mode,
            producer_pulse_count,
            exec_count
        );
    end

    //
    // 7. Simulation timeout
    //
    initial begin
        #2000;
        $display("ERROR: Simulation timeout!");
        $display("Producer Count  = %0d", producer_pulse_count);
        $display("Execution Count = %0d", exec_count);
        $finish;
    end

endmodule