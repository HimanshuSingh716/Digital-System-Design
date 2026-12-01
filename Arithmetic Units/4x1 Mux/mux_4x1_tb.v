module mux_4x1_tb;

    reg [1:0] sel;
    reg i0;
    reg i1;
    reg i2;
    reg i3;

    wire y;

    mux_4x1 uut (
        .sel(sel),
        .i0(i0),
        .i1(i1),
        .i2(i2),
        .i3(i3),
        .y(y)
    );

    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, mux_4x1_tb);

        i0 = 0; i1 = 1; i2 = 1; i3 = 0;
        sel = 2'b00; #10;
        sel = 2'b01; #10;
        sel = 2'b10; #10;
        sel = 2'b11; #10;

        i0 = 1; i1 = 0; i2 = 1; i3 = 1;
        sel = 2'b00; #10;
        sel = 2'b01; #10;
        sel = 2'b10; #10;
        sel = 2'b11; #10;

        $finish;
    end

endmodule
