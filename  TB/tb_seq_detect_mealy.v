`timescale 1ns/1ps

module tb_seq_detect_mealy;
    reg clk;
    reg rst;
    reg din;
    wire y;

    // DUT
    seq_detect_mealy dut (
        .clk(clk),
        .rst(rst),
        .din(din),
        .y(y)
    );

    // Clock: 10ns period
    initial clk = 0;
    always #5 clk = ~clk;

    integer idx;

    // VCD dump
    initial begin
        $dumpfile("dump.vcd");              // Save in current folder
        $dumpvars(0, tb_seq_detect_mealy);  // Dump everything in tb
        $dumpvars(0, dut.state);            // Dump FSM state
    end

    // Task: apply one bit at a time
    task apply_bit(input integer bitval);
    begin
        din = bitval[0];
        @(posedge clk);
        if (y) $display("y=1 pulse at index %0d", idx);
        idx = idx + 1;
    end
    endtask

    // Task: run a named stream
    task run_stream(input [256*8-1:0] name);
    begin
        $display("\n=== Running stream: %0s ===", name);
        idx = 0;
    end
    endtask

    initial begin
        // Reset
        rst = 1; din = 0; idx = 0;
        repeat (2) @(posedge clk);
        rst = 0;

        // Test vectors
        run_stream("1101");
        apply_bit(1); apply_bit(1); apply_bit(0); apply_bit(1);

        run_stream("1101101");
        apply_bit(1); apply_bit(1); apply_bit(0); apply_bit(1);
        apply_bit(1); apply_bit(0); apply_bit(1);

        run_stream("11101");
        apply_bit(1); apply_bit(1); apply_bit(1); apply_bit(0); apply_bit(1);

        run_stream("1101101101");
        apply_bit(1); apply_bit(1); apply_bit(0); apply_bit(1);
        apply_bit(1); apply_bit(0); apply_bit(1); apply_bit(1); apply_bit(0); apply_bit(1);

        repeat (2) @(posedge clk);
        $display("\nAll tests finished. Open dump.vcd in GTKWave.");
        $finish;
    end
endmodule
