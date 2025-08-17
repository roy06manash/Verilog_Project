`timescale 1ns/1ps

module seq_detect_mealy (
    input  clk,
    input  rst,
    input  din,
    output reg y
);

    // State encoding (2 bits)
    parameter S0 = 2'b00;  // no match
    parameter S1 = 2'b01;  // saw 1
    parameter S2 = 2'b10;  // saw 11
    parameter S3 = 2'b11;  // saw 110

    reg [1:0] state, next_state;

    // State register
    always @(posedge clk) begin
        if (rst)
            state <= S0;
        else
            state <= next_state;
    end

    // Next-state logic + Mealy output
    always @(*) begin
        // Defaults
        next_state = state;
        y = 1'b0;

        case (state)
            S0: begin
                if (din) next_state = S1;
                else     next_state = S0;
            end

            S1: begin
                if (din) next_state = S2;
                else     next_state = S0;
            end

            S2: begin
                if (din) next_state = S2;  // still seeing "11.."
                else     next_state = S3;
            end

            S3: begin
                if (din) begin
                    next_state = S1; // because last '1' may start new match
                    y = 1'b1;        // detection pulse
                end
                else begin
                    next_state = S0;
                end
            end
        endcase
    end

endmodule

