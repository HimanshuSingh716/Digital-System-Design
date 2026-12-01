module mux_4x1 (
    input wire [1:0] sel,
    input wire i0,
    input wire i1,
    input wire i2,
    input wire i3,
    output wire y
);

    // Hardware logic
    assign y = sel[1] ? (sel[0] ? i3 : i2) : (sel[0] ? i1 : i0);

endmodule
