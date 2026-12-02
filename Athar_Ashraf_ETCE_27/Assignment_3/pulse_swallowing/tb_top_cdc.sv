`timescale 1ns/1ps

module tb_top_cdc;

    logic clkA;
    logic clkB;
    logic rstA_n;
    logic rstB_n;
    logic trigger_en;
    logic burst_mode;
    logic [7:0] exec_count;
    logic [7:0] producer_pulse_count;
    logic cmd_pulse;
    logic done_pulse;

    top_cdc DUT (
        .clkA(clkA),
        .rstA_n(rstA_n),
        .clkB(clkB),
        .rstB_n(rstB_n),
        .trigger_en(trigger_en),
        .burst_mode(burst_mode),
        .exec_count(exec_count),
        .producer_pulse_count(producer_pulse_count),
        .cmd_pulse(cmd_pulse),
        .done_pulse(done_pulse)
    );

    initial begin
        clkA = 1'b0;
        forever #5 clkA = ~clkA;
    end

    initial begin
        clkB = 1'b0;
        #5;
        forever #11.5 clkB = ~clkB;
    end

    initial begin
        rstA_n = 1'b0;
        rstB_n = 1'b0;
        trigger_en = 1'b0;
        burst_mode = 1'b0;

        #22;

        rstA_n = 1'b1;
        rstB_n = 1'b1;

        burst_mode = 1'b1;

        #5;
        trigger_en = 1'b1;

        #10;
        trigger_en = 1'b0;

        #220;

        $display("--------------------------------------------------");
        $display("                SIMULATION RESULTS                ");
        $display("--------------------------------------------------");
        $display("Producer Pulse Count = %0d", producer_pulse_count);
        $display("Execution Count      = %0d", exec_count);

        if (exec_count < producer_pulse_count)
            $display("RESULT: COMMAND PULSE LOST!");
        else
            $display("RESULT: NO COMMAND LOSS DETECTED");

        $display("--------------------------------------------------");
        $finish;
    end

    // 6. Monitor important signals
    initial begin
        $monitor(
            "Time=%0t | cmd_pulse=%b | done_pulse=%b | Producer_Count=%0d | Exec_Count=%0d",
            $time,
            cmd_pulse,
            done_pulse,
            producer_pulse_count,
            exec_count
        );
    end

endmodule