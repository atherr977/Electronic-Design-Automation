`timescale 1ns/1ps

module fsm_1 (
    input logic clkA,
    input logic rstA_n,
    input logic trigger_en,
    input logic burst_mode,
    output logic cmd_pulse,
    output logic [7:0] producer_pulse_count
);

    // State declaration
    typedef enum logic [2:0] {
        IDLE,
        SEND_PULSE_1,
        CHECK_BURST_MODE,
        WAIT_1,
        SEND_PULSE_2
    } producer_state_t;

    producer_state_t p_state, p_next_state;

    // Next-state logic
    always_comb begin
        // Default
        p_next_state = p_state;
        case (p_state)
            IDLE: begin
                if (trigger_en)
                    p_next_state = SEND_PULSE_1;
                else
                    p_next_state = IDLE;
            end
            SEND_PULSE_1: begin
                p_next_state = CHECK_BURST_MODE;
            end
            CHECK_BURST_MODE: begin
                if (burst_mode)
                    p_next_state = WAIT_1;
                else
                    p_next_state = IDLE;
            end
            WAIT_1: begin
                p_next_state = SEND_PULSE_2;
            end
            SEND_PULSE_2: begin
                p_next_state = IDLE;
            end
            default: begin
                p_next_state = IDLE;
            end
        endcase
    end

    // State transition
    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n)
            p_state <= IDLE;
        else
            p_state <= p_next_state;
    end

    // Output logic
    always_comb begin
        cmd_pulse = 1'b0;
        case (p_state)
            SEND_PULSE_1: cmd_pulse = 1'b1;
            SEND_PULSE_2: cmd_pulse = 1'b1;
            default:      cmd_pulse = 1'b0;
        endcase
    end

    // 5. Producer pulse counter
    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n)
            producer_pulse_count <= 8'd0;
        else if ((p_state == SEND_PULSE_1) || (p_state == SEND_PULSE_2))
            producer_pulse_count <= producer_pulse_count + 8'd1;
    end

endmodule
