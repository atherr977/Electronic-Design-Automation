`timescale 1ns/1ps

module fsm_1_handshake (
    input logic clkA,
    input logic rstA_n,
    input logic trigger_en,
    input logic burst_mode,
    input logic ack,
    output logic cmd_req,
    output logic [7:0] producer_pulse_count,
    output logic ack_sync_ff2 // for 2 ff synchronyzer
);

    typedef enum logic [1:0] {
        IDLE,
        WAIT_ACK_HIGH,
        WAIT_ACK_LOW
    } producer_state_t;

    producer_state_t p_state, p_next_state;

    // two ff synchronyzer
    logic ack_sync_ff1;

    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n) begin
            ack_sync_ff1 <= 1'b0;
            ack_sync_ff2 <= 1'b0;
        end
        else begin
            ack_sync_ff1 <= ack;
            ack_sync_ff2 <= ack_sync_ff1;
        end
    end

    logic [1:0] pending_count; // Pending request counter
    logic launch_request;

    // Launch when a request is waiting
    // and Producer is in IDLE state
    assign launch_request = (p_state == IDLE) && (pending_count != 0);

    logic [1:0] incoming_requests; // Incoming request calculation

    always_comb begin
        incoming_requests = 2'd0;
        if (trigger_en) begin
            if (burst_mode)
                incoming_requests = 2'd2;
            else
                incoming_requests = 2'd1;
        end
    end

    // Pending counter update
    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n)
            pending_count <= 2'd0;
        else begin
            case ({trigger_en, launch_request})
                2'b10:
                    pending_count <= pending_count + incoming_requests;
                2'b01:
                    pending_count <= pending_count - 2'd1;
                2'b11:
                    pending_count <= pending_count + incoming_requests - 2'd1;
                default:
                    pending_count <= pending_count;
            endcase
        end
    end

    // Next state logic
    always_comb begin
        p_next_state = p_state;
        case (p_state)
            IDLE: begin
                if (launch_request)
                    p_next_state = WAIT_ACK_HIGH;
            end
            WAIT_ACK_HIGH: begin
                if (ack_sync_ff2)
                    p_next_state = WAIT_ACK_LOW;
            end
            WAIT_ACK_LOW: begin
                if (!ack_sync_ff2)
                    p_next_state = IDLE;
            end
            default:
                p_next_state = IDLE;
        endcase
    end

    // State register
    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n)
            p_state <= IDLE;
        else
            p_state <= p_next_state;
    end

    // Request generation
    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n)
            cmd_req <= 1'b0;
        else begin
            case (p_state)
                IDLE: begin
                    if (launch_request)
                        cmd_req <= 1'b1;
                end
                WAIT_ACK_HIGH: begin
                    if (ack_sync_ff2)
                        cmd_req <= 1'b0;
                end
                default:
                    cmd_req <= cmd_req;
            endcase
        end
    end

    // Producer request counter
    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n)
            producer_pulse_count <= 8'd0;
        else if (launch_request)
            producer_pulse_count <= producer_pulse_count + 8'd1;
    end

endmodule