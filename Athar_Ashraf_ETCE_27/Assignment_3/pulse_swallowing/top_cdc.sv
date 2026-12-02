`timescale 1ns/1ps

module top_cdc (
    // Clock and reset inputs
    input logic clkA,
    input logic rstA_n,
    input logic clkB,
    input logic rstB_n,

    // Control inputs
    input logic trigger_en,
    input logic burst_mode,

    // Output counters
    output logic [7:0] exec_count,
    output logic [7:0] producer_pulse_count,

    // for checkking purpose
    output logic cmd_pulse,
    output logic done_pulse
);

    //
    // Internal signals connecting the three FSMs
    //
    logic cmd_pulse;
    logic done_pulse;

    // FSM 1: Producer (Clock Domain A)
    fsm_1 U1 (
        .clkA(clkA),
        .rstA_n(rstA_n),
        .trigger_en(trigger_en),
        .burst_mode(burst_mode),
        .cmd_pulse(cmd_pulse),
        .producer_pulse_count(producer_pulse_count)
    );

    // FSM 2: Executor (Clock Domain B)
    fsm_2 U2 (
        .clkB(clkB),
        .rstB_n(rstB_n),
        .cmd_pulse(cmd_pulse),
        .done_pulse(done_pulse)
    );

    // FSM 3: Logger (Clock Domain A)
    fsm_3 U3 (
        .clkA(clkA),
        .rstA_n(rstA_n),
        .done_pulse(done_pulse),
        .exec_count(exec_count)
    );

endmodule