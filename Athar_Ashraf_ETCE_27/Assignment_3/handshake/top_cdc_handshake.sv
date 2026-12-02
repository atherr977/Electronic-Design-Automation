`timescale 1ns/1ps

module top_cdc_handshake (
	input logic clkA,
	input logic rstA_n,
	input logic clkB,
	input logic rstB_n,
	input logic trigger_en,
	input logic burst_mode,
	output logic [7:0] exec_count,
	output logic [7:0] producer_pulse_count
);
	// Internal handshake signals
	logic cmd_req;
	logic ack;
	logic ack_sync_ff2;
	
	fsm_1_handshake U1 (
		.clkA(clkA),
		.rstA_n(rstA_n),
		.trigger_en(trigger_en),
		.burst_mode(burst_mode),
		.ack(ack),
		.cmd_req(cmd_req),
		.producer_pulse_count(producer_pulse_count),
		.ack_sync_ff2(ack_sync_ff2)
	);
	
	fsm_2_handshake U2 (
		.clkB(clkB),
		.rstB_n(rstB_n),
		.cmd_req(cmd_req),
		.ack(ack)
	);
	fsm_3_handshake U3 (
		.clkA(clkA),
		.rstA_n(rstA_n),
		.ack_sync_ff2(ack_sync_ff2),
		.exec_count(exec_count)
	);
endmodule