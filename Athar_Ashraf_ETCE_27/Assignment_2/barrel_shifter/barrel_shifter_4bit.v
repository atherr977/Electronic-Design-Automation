`timescale 1ns / 1ps

module barrel_shifter_4bit (
    input  wire [3:0] data_in,    // 4-bit data input
    input  wire [1:0] shift_amt,  // Shift amount: 0 to 3 positions
    input  wire [1:0] mode,       // 2'b00: SHL, 2'b01: SHR, 2'b10: ROL, 2'b11: ROR
    output reg  [3:0] data_out    // 4-bit shifted/rotated result
);

    // Operation Mode Definitions
    localparam MODE_SHL = 2'b00; // Logical Shift Left
    localparam MODE_SHR = 2'b01; // Logical Shift Right
    localparam MODE_ROL = 2'b10; // Circular Rotate Left
    localparam MODE_ROR = 2'b11; // Circular Rotate Right

    always @(*) begin
        case (mode)
            MODE_SHL: begin
                // Logical Shift Left: Vacated bits filled with 0
                case (shift_amt)
                    2'd0: data_out = data_in;
                    2'd1: data_out = {data_in[2:0], 1'b0};
                    2'd2: data_out = {data_in[1:0], 2'b00};
                    2'd3: data_out = {data_in[0],   3'b000};
                    default: data_out = data_in;
                endcase
            end

            MODE_SHR: begin
                // Logical Shift Right: Vacated bits filled with 0
                case (shift_amt)
                    2'd0: data_out = data_in;
                    2'd1: data_out = {1'b0,   data_in[3:1]};
                    2'd2: data_out = {2'b00,  data_in[3:2]};
                    2'd3: data_out = {3'b000, data_in[3]};
                    default: data_out = data_in;
                endcase
            end

            MODE_ROL: begin
                // Circular Rotate Left: Bits shifted out from MSB wrap to LSB
                case (shift_amt)
                    2'd0: data_out = data_in;
                    2'd1: data_out = {data_in[2:0], data_in[3]};
                    2'd2: data_out = {data_in[1:0], data_in[3:2]};
                    2'd3: data_out = {data_in[0],   data_in[3:1]};
                    default: data_out = data_in;
                endcase
            end

            MODE_ROR: begin
                // Circular Rotate Right: Bits shifted out from LSB wrap to MSB
                case (shift_amt)
                    2'd0: data_out = data_in;
                    2'd1: data_out = {data_in[0],   data_in[3:1]};
                    2'd2: data_out = {data_in[1:0], data_in[3:2]};
                    2'd3: data_out = {data_in[2:0], data_in[3]};
                    default: data_out = data_in;
                endcase
            end

            default: data_out = data_in;
        endcase
    end

endmodule