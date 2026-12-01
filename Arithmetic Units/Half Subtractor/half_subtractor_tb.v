module half_subtractor_tb;

    // Inputs (Registers hold values)
    reg a;
    reg b;

    // Outputs (Wires connect to the module)
    wire diff;
    wire borrow;

    // Instantiate the Half Subtractor
    half_subtractor uut (
        .a(a),
        .b(b),
        .diff(diff),
        .borrow(borrow)
    );

    initial begin
        // These two lines are CRUCIAL. They tell the simulator to generate a waveform file.
        $dumpfile("waveform.vcd");
        $dumpvars(0, half_subtractor_tb);

        // Apply test vectors (truth table)
        a = 0; b = 0; #10; // Wait 10 time units
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        // End simulation
        $finish;
    end

endmodule
