`timescale 1ns/1ps

module fsm_2_handshake (
    input logic clkB,
    input logic rstB_n,
    input logic cmd_req,
    output logic ack
);

    // Two flop synchronizer
    logic req_sync_ff1;
    logic req_sync_ff2;

    always_ff @(posedge clkB or negedge rstB_n) begin
        if (!rstB_n) begin
            req_sync_ff1 <= 1'b0;
            req_sync_ff2 <= 1'b0;
        end
        else begin
            req_sync_ff1 <= cmd_req;
            req_sync_ff2 <= req_sync_ff1;
        end
    end

    // FSM state declaration
    typedef enum logic [2:0] {
        IDLE,
        EXECUTE_1,
        EXECUTE_2,
        EXECUTE_3,
        WAIT_REQ_LOW
    } executor_state_t;

    executor_state_t e_state, e_next_state;

    // Next state logic
    always_comb begin
        e_next_state = e_state;
        case (e_state)
            IDLE: begin
                if (req_sync_ff2)
                    e_next_state = EXECUTE_1;
            end
            EXECUTE_1: begin
                e_next_state = EXECUTE_2;
            end
            EXECUTE_2: begin
                e_next_state = EXECUTE_3;
            end
            EXECUTE_3: begin
                e_next_state = WAIT_REQ_LOW;
            end
            WAIT_REQ_LOW: begin
                if (!req_sync_ff2)
                    e_next_state = IDLE;
            end
            default: begin
                e_next_state = IDLE;
            end
        endcase
    end

    // State register
    always_ff @(posedge clkB or negedge rstB_n) begin
        if (!rstB_n)
            e_state <= IDLE;
        else
            e_state <= e_next_state;
    end

    // Acknowledgement generation
    always_comb begin
        ack = 1'b0;
        case (e_state)
            WAIT_REQ_LOW:
                ack = 1'b1;
            default:
                ack = 1'b0;
        endcase
    end

endmodule