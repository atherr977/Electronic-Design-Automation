`timescale 1ns/1ps

module fsm_3_handshake (
    input logic clkA,
    input logic rstA_n,
    input logic ack_sync_ff2,
    output logic [7:0] exec_count
);

    //
    // 1. Previous acknowledgement value
    //
    logic ack_sync_ff2_d;

    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n)
            ack_sync_ff2_d <= 1'b0;
        else
            ack_sync_ff2_d <= ack_sync_ff2;
    end

    //
    // 2. Rising edge detection
    //
    logic ack_event;
    assign ack_event = ack_sync_ff2 & ~ack_sync_ff2_d;

    //
    // 3. Logger FSM state declaration
    //
    typedef enum logic {
        LOG_IDLE,
        LOG_INCREMENT
    } logger_state_t;

    logger_state_t l_state, l_next_state;

    //
    // 4. Next-state logic
    //
    always_comb begin
        l_next_state = l_state;
        case (l_state)
            LOG_IDLE: begin
                if (ack_event)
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

    //
    // 5. State register
    //
    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n)
            l_state <= LOG_IDLE;
        else
            l_state <= l_next_state;
    end

    //
    // 6. Execution counter
    //
    always_ff @(posedge clkA or negedge rstA_n) begin
        if (!rstA_n)
            exec_count <= 8'd0;
        else if (l_state == LOG_INCREMENT)
            exec_count <= exec_count + 8'd1;
    end

endmodule
