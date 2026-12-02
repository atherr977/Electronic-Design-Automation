`timescale 1ns/1ps

module fsm_2 (
    input logic clkB,
    input logic rstB_n,
    input logic cmd_pulse,
    output logic done_pulse
);

    // Two flop synchronizer
    logic sync_ff1;
    logic sync_ff2;

    always_ff @(posedge clkB or negedge rstB_n) begin
        if (!rstB_n) begin
            sync_ff1 <= 1'b0;
            sync_ff2 <= 1'b0;
        end
        else begin
            sync_ff1 <= cmd_pulse;
            sync_ff2 <= sync_ff1;
        end
    end

    // Edge detection
    logic sync_ff2_d;
    logic cmd_event;

    always_ff @(posedge clkB or negedge rstB_n) begin
        if (!rstB_n)
            sync_ff2_d <= 1'b0;
        else
            sync_ff2_d <= sync_ff2;
    end

    assign cmd_event = sync_ff2 & ~sync_ff2_d;

    // FSM state declaration
    typedef enum logic [2:0] {
        IDLE,
        EXECUTE_1,
        EXECUTE_2,
        EXECUTE_3,
        DONE
    } executor_state_t;

    executor_state_t e_state, e_next_state;

    // Next state logic
    always_comb begin
        e_next_state = e_state;
        case (e_state)
            IDLE: begin
                if (cmd_event)
                    e_next_state = EXECUTE_1;
                else
                    e_next_state = IDLE;
            end
            EXECUTE_1: begin
                e_next_state = EXECUTE_2;
            end
            EXECUTE_2: begin
                e_next_state = EXECUTE_3;
            end
            EXECUTE_3: begin
                e_next_state = DONE;
            end
            DONE: begin
                e_next_state = IDLE;
            end
            default: begin
                e_next_state = IDLE;
            end
        endcase
    end

    // State transition
    always_ff @(posedge clkB or negedge rstB_n) begin
        if (!rstB_n)
            e_state <= IDLE;
        else
            e_state <= e_next_state;
    end

    // Output logic
    always_comb begin
        done_pulse = 1'b0;
        case (e_state)
            DONE:    done_pulse = 1'b1;
            default: done_pulse = 1'b0;
        endcase
    end

endmodule