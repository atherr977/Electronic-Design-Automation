`timescale 1ns/1ps

module fsm_3 (
    input logic clkA,
    input logic rstA_n,
    input logic done_pulse,
    output logic [7:0] exec_count
);

    // Two flop synchronizer for done_pulse
    logic done_sync_ff1;
    logic done_sync_ff2;

    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n) begin
            done_sync_ff1 <= 1'b0;
            done_sync_ff2 <= 1'b0;
        end
        else begin
            done_sync_ff1 <= done_pulse;
            done_sync_ff2 <= done_sync_ff1;
        end
    end

    // Edge detection
    logic done_sync_ff2_d;
    logic done_event;

    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n)
            done_sync_ff2_d <= 1'b0;
        else
            done_sync_ff2_d <= done_sync_ff2;
    end

    assign done_event = done_sync_ff2 & ~done_sync_ff2_d;

    // Logger FSM state declaration
    typedef enum logic [0:0] {
        LOG_IDLE,
        LOG_INCREMENT
    } logger_state_t;

    logger_state_t l_state, l_next_state;

    // Next state logic
    always_comb begin
        l_next_state = l_state;
        case (l_state)
            LOG_IDLE: begin
                if (done_event)
                    l_next_state = LOG_INCREMENT;
                else
                    l_next_state = LOG_IDLE;
            end
            LOG_INCREMENT: begin
                l_next_state = LOG_IDLE;
            end
            default: begin
                l_next_state = LOG_IDLE;
            end
        endcase
    end

    // State transition
    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n)
            l_state <= LOG_IDLE;
        else
            l_state <= l_next_state;
    end

    // counter
    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n)
            exec_count <= 8'd0;
        else if (l_state == LOG_INCREMENT)
            exec_count <= exec_count + 8'd1;
    end

endmodule
