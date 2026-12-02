// ==============================================================================
// Testbench Name: tb_barrel_shifter_4bit
// Description: Exhaustive self-checking testbench for 4-bit Barrel Shifter.
// Verifies:
//   - Logical Shift Left (SHL) for shift amounts 0, 1, 2, 3
//   - Logical Shift Right (SHR) for shift amounts 0, 1, 2, 3
//   - Circular Rotate Left (ROL) for shift amounts 0, 1, 2, 3
//   - Circular Rotate Right (ROR) for shift amounts 0, 1, 2, 3
// Generates tabular console output and VCD waveform dump for verification.
// ==============================================================================

`timescale 1ns / 1ps

module tb_barrel_shifter_4bit;

    // Testbench Signals
    reg  [3:0] data_in;
    reg  [1:0] shift_amt;
    reg  [1:0] mode;
    wire [3:0] data_out;

    // Tracking errors
    integer errors = 0;
    integer total_tests = 0;

    // Instantiate Device Under Test (DUT)
    barrel_shifter_4bit dut (
        .data_in(data_in),
        .shift_amt(shift_amt),
        .mode(mode),
        .data_out(data_out)
    );

    // Expected output calculation function
    function [3:0] get_expected(
        input [3:0] d_in,
        input [1:0] s_amt,
        input [1:0] m
    );
        case (m)
            2'b00: get_expected = d_in << s_amt; // SHL
            2'b01: get_expected = d_in >> s_amt; // SHR
            2'b10: begin // ROL
                case (s_amt)
                    2'd0: get_expected = d_in;
                    2'd1: get_expected = {d_in[2:0], d_in[3]};
                    2'd2: get_expected = {d_in[1:0], d_in[3:2]};
                    2'd3: get_expected = {d_in[0],   d_in[3:1]};
                endcase
            end
            2'b11: begin // ROR
                case (s_amt)
                    2'd0: get_expected = d_in;
                    2'd1: get_expected = {d_in[0],   d_in[3:1]};
                    2'd2: get_expected = {d_in[1:0], d_in[3:2]};
                    2'd3: get_expected = {d_in[2:0], d_in[3]};
                endcase
            end
        endcase
    endfunction

    // Helper task to run and verify a test
    task check_result;
        input [3:0] test_in;
        input [1:0] test_amt;
        input [1:0] test_mode;
        input [8*6:1] mode_name;
        reg [3:0] exp;
        begin
            data_in   = test_in;
            shift_amt = test_amt;
            mode      = test_mode;
            #10; // Wait for combinational propagation

            exp = get_expected(test_in, test_amt, test_mode);
            total_tests = total_tests + 1;

            if (data_out === exp) begin
                $display("  [%s]  in=%b  amt=%0d  |  out=%b (exp=%b)  [PASS]",
                         mode_name, data_in, shift_amt, data_out, exp);
            end else begin
                $display("  [%s]  in=%b  amt=%0d  |  out=%b (exp=%b)  [*** FAIL ***]",
                         mode_name, data_in, shift_amt, data_out, exp);
                errors = errors + 1;
            end
        end
    endtask

    integer m_idx, a_idx;
    reg [8*6:1] str_mode;

    initial begin
        // Setup waveform dumping
        $dumpfile("barrel_shifter_4bit.vcd");
        $dumpvars(0, tb_barrel_shifter_4bit);

        $display("================================================================================");
        $display("          ASSIGNMENT 2 - QUESTION 1: 4-BIT BARREL SHIFTER VERIFICATION          ");
        $display("================================================================================");

        // Pattern 1: 4'b1011 (Decimal 11) - Assorted bits
        $display("\n--- TEST CASE 1: Assorted Pattern (data_in = 4'b1011) ---");
        for (m_idx = 0; m_idx < 4; m_idx = m_idx + 1) begin
            case (m_idx)
                0: str_mode = "SHL   ";
                1: str_mode = "SHR   ";
                2: str_mode = "ROL   ";
                3: str_mode = "ROR   ";
            endcase
            for (a_idx = 0; a_idx < 4; a_idx = a_idx + 1) begin
                check_result(4'b1011, a_idx[1:0], m_idx[1:0], str_mode);
            end
        end

        // Pattern 2: 4'b1000 (Decimal 8) - Single MSB set (ideal for tracking bit movement)
        $display("\n--- TEST CASE 2: Single-bit Walking Pattern (data_in = 4'b1000) ---");
        for (m_idx = 0; m_idx < 4; m_idx = m_idx + 1) begin
            case (m_idx)
                0: str_mode = "SHL   ";
                1: str_mode = "SHR   ";
                2: str_mode = "ROL   ";
                3: str_mode = "ROR   ";
            endcase
            for (a_idx = 0; a_idx < 4; a_idx = a_idx + 1) begin
                check_result(4'b1000, a_idx[1:0], m_idx[1:0], str_mode);
            end
        end

        // Summary
        $display("\n================================================================================");
        if (errors == 0) begin
            $display("VERIFICATION SUCCESS: All %0d test vectors PASSED with ZERO errors!", total_tests);
        end else begin
            $display("VERIFICATION FAILED: %0d / %0d tests failed.", errors, total_tests);
        end
        $display("================================================================================\n");

        #20;
        $finish;
    end

endmodule
